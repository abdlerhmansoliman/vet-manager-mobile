# Code Review: Mobile PDF Export for Clinical Cases and Visits

## Summary

The feature works in the online case, but it conflicts with the app's offline-first design and with its BLoC-based layering. It also accepts unvalidated binary responses and leaks raw exceptions to users. The PR also bundles two unrelated behavioral changes, in `dose_validators` and `conflict_resolver`, that carry their own regression risk and have no tests.

| Severity | Count |
|---|---|
| 🔴 Blocker | 4 |
| 🟠 High | 6 |
| 🟡 Medium | 7 |
| 🔵 Low / Nit | 5 |

---

## 🔴 Blockers

### B1. The export ignores local sync state, so PDFs can be missing or stale

Cases and visits are created and edited in Drift first and synced later. The export calls the server unconditionally, which causes three problems:

- **Unsynced entity:** a record created offline doesn't exist on the server yet. The user sees `NotFoundException: Visit encounter not found`, which is confusing for data they can see on screen.
- **Pending edits:** the server renders the *last synced* version. A vet could print and hand over a report that is missing a just-entered diagnosis or dose. For a clinical document, this is a patient-safety problem, not just a UX problem.
- **Case dossier:** it aggregates child visits, so any pending visit makes the whole dossier stale.

**Fix:** gate the export on sync state, and give each failure its own localized message.

```dart
// Repository (or a dedicated use case)
Future<PdfExportReadiness> checkCaseExportReadiness(String caseId) async {
  final tenantId = await _getTenantId();
  final pending = await _dao.countPendingOutboxForCaseTree(tenantId, caseId); // case + visits
  if (pending > 0) return PdfExportReadiness.pendingSync;
  final synced = await _dao.isCaseSynced(tenantId, caseId);
  return synced ? PdfExportReadiness.ready : PdfExportReadiness.notYetSynced;
}
```

In the UI, disable the button or show `l10n.pdfExportRequiresSync` ("Sync pending changes before exporting"). Optionally add a "Sync now" action. Map `ConnectionException` to `l10n.pdfExportRequiresConnection`.

### B2. Response body is never checked to be a PDF

The code passes anything non-empty straight to `Printing.layoutPdf`. A 200 response that isn't a PDF can come from:

- a captive portal,
- a proxy error page,
- a misrouted SPA fallback (`index.html`),
- a JSON 200 error envelope.

Depending on platform, this either crashes the native renderer or shows a blank or corrupt document. The code also places no limit on response size, and `ResponseType.bytes` buffers the entire body in memory.

**Fix:**

```dart
static const _pdfMagic = [0x25, 0x50, 0x44, 0x46, 0x2D]; // "%PDF-"
static const _maxPdfBytes = 50 * 1024 * 1024;

Uint8List _validatePdf(Response<List<int>> response, String emptyMessage) {
  final data = response.data;
  if (data == null || data.isEmpty) {
    throw ServerException(message: emptyMessage);
  }
  final contentType = response.headers.value(Headers.contentTypeHeader) ?? '';
  if (!contentType.toLowerCase().startsWith('application/pdf')) {
    throw const ServerException(message: 'Unexpected response type for PDF export.');
  }
  if (data.length < _pdfMagic.length ||
      !List.generate(_pdfMagic.length, (i) => data[i] == _pdfMagic[i]).every((b) => b)) {
    throw const ServerException(message: 'Received invalid PDF document.');
  }
  if (data.length > _maxPdfBytes) {
    throw const ServerException(message: 'PDF exceeds maximum supported size.');
  }
  return data is Uint8List ? data : Uint8List.fromList(data);
}
```

### B3. A hidden second `ApiClient` is created as a fallback

```dart
_apiClient = apiClient ?? ApiClient(storageService: storageService),
```

If any call site (DI, tests, background isolate) omits `apiClient`, it silently gets a separately configured client. That client may lack the shared auth-refresh interceptor, base URL override, tenant header injection, or certificate pinning. The failure then appears as random 401s or, worse, requests sent without pinning.

**Fix:** make the parameter `required`. Better, move remote calls out of this repository entirely (see H1).

```dart
CaseRepositoryImpl({
  required ClinicalCaseDao dao,
  required ISecureStorageService storageService,
  required ApiClient apiClient,
  Uuid? uuid,
})
```

### B4. `_clearQuarantine` with `isNotIn` silently skips rows whose `reason` is NULL

```dart
q.reason.isNotIn(const ['cross_tenant_collision', 'immutable_record'])
```

In SQL, `NULL NOT IN (...)` evaluates to `NULL`, which is treated as false. If `reason` is nullable, as legacy or partially written rows may be, those quarantine rows will **never be cleared**, even after successful ingestion. That entity stays stuck in quarantine.

**Fix:**

```dart
(q.reason.isNull() |
 q.reason.isNotIn(const ['cross_tenant_collision', 'immutable_record']))
```

There is also a policy gap. Security rejections are now permanently sticky, but there is no explicit resolution path (admin review or a forensic export followed by deletion). Confirm whether a sticky quarantine row blocks subsequent pushes or pulls for that `entityId`. If it does, a single false-positive collision permanently orphans a record. Add a tested `resolveSecurityQuarantine(..., resolvedBy:)` API.

---

## 🟠 High

### H1. Architecture: a local-first repository now has a hidden network dependency, and logic lives in widgets

- `CaseRepositoryImpl` was purely a Drift repository. Mixing remote report generation into it blurs the offline contract: callers can no longer assume `ICaseRepository` methods work offline.
  - **Fix:** create `IClinicalReportRepository` backed by a `ClinicalReportRemoteDataSource`.
- Export orchestration (loading flag, error mapping, printing) is copy-pasted into two `StatefulWidget`s. The rest of the feature uses BLoC.
  - **Fix:** extract a `PdfExportCubit` with states `idle | loading | success | failure(reason)`.
  - Wrap `Printing` behind an injectable `IPdfPresenter` so tap flows become testable (see M6).

### H2. Path parameters are interpolated without encoding

```dart
'/visits/$visitId/pdf'
```

IDs can come from route params and deep links. A crafted value such as `../admin/x` or `x?tenant=other` changes the request path or query. Even with server-side authorization this is poor hygiene, and it can hit unintended endpoints that use the same auth token.

**Fix:**

```dart
final _uuidRe = RegExp(r'^[0-9a-fA-F-]{36}$');
if (!_uuidRe.hasMatch(visitId)) throw const ValidationException(message: 'Invalid visit id');
final path = '/visits/${Uri.encodeComponent(visitId)}/pdf';
```

### H3. Raw exception text is shown to users, and the fallback string is not localized

```dart
final msg = e is AppException ? e.message : e.toString();
AppSnackbar.showError(context, 'Repository unavailable for PDF export');
```

- `e.toString()` can expose:
  - URLs,
  - `PlatformException` codes,
  - `FormatException` source snippets,
  - internal type names.
- The hardcoded English text breaks the Arabic UI.

**Fix:**

```dart
} catch (e, st) {
  log.error('PDF export failed', e, st);
  if (!mounted) return;
  AppSnackbar.showError(context, _mapExportError(context.l10n, e));
}

String _mapExportError(AppLocalizations l10n, Object e) => switch (e) {
  ConnectionException() => l10n.pdfExportNoConnection,
  NotFoundException()   => l10n.pdfExportNotSynced,
  AppException(:final message) => message,
  _ => l10n.pdfExportFailedGeneric,
};
```

### H4. Requests are not cancelled and have no export-specific timeout

- Navigating away leaves the request running and buffering a potentially large PDF.
- Server-side dossier generation (many visits, embedded images) can easily exceed the default `receiveTimeout`. The result is spurious timeouts on exactly the largest, most important cases.

**Fix:**

```dart
final _cancelToken = CancelToken();
@override
void dispose() { _cancelToken.cancel('disposed'); super.dispose(); }

// repo
_apiClient.get<List<int>>(path,
  cancelToken: cancelToken,
  options: Options(
    responseType: ResponseType.bytes,
    receiveTimeout: const Duration(seconds: 90),
    headers: {'Accept': 'application/pdf'},
  ));
```

Treat `DioExceptionType.cancel` as silent, with no snackbar.

### H5. PHI exposure through the print pipeline

- `Printing.layoutPdf` hands the document to the OS print spooler or cloud print. It may land in:
  - print history,
  - an AirPrint or Google Cloud print queue,
  - the share sheet's "Save to Files" option.
- The filename `Case_<caseNumber>_Dossier.pdf` puts a clinical identifier into OS-level logs.
- Things to confirm with compliance:
  - Is this acceptable under the clinic's data policy?
  - Should the export be audited server-side (who exported, when, which entity)?
  - Should open or unsigned visits be watermarked "DRAFT"?
- Server side, verify that `/visits/{id}/pdf` enforces tenant and role authorization. The client cannot protect against IDOR. Add an integration test that a cross-tenant ID returns 404 or 403.

### H6. `dose_validators` change can reject existing local data

```dart
if (tz == null) {
  final isSqlFormat = s.contains(' ') && !s.contains('T');
  if (!isSqlFormat) return null;
  return wall;
}
```

- **Regression:** Dart's `DateTime(...).toIso8601String()` on a local, non-UTC DateTime emits no `Z`, for example `2024-05-01T10:00:00.000`. Any persisted or locally generated values in that form previously parsed and are now rejected. That can block dose entry or sync validation.
- **Wrong signal:** the check inspects the whole string rather than the separator the regex captured.
  - Untrimmed input with a trailing space, such as `"2024-05-01T10:00 "`, is misclassified.
  - A date-only string is rejected even if the regex permits it.
- **Inconsistent semantics:** naive SQL timestamps are treated as UTC while naive ISO timestamps are rejected. Pick one documented policy.

**Fix:** use the captured separator group, and run a data migration or audit before tightening.

```dart
final sep = m[4]; // whichever group captures 'T' / ' '
if (tz == null) return sep == ' ' ? wall : null;
```

This change belongs in its own PR, with tests covering every input shape.

---

## 🟡 Medium

### M1. The new `ErrorInterceptor` byte-decoding branch is untested

The repository tests throw a `DioException` with `data: {'message': ...}` (a Map). With `ResponseType.bytes`, a real error body arrives as `List<int>`, which is the path this PR adds. Add a test:

```dart
response: Response(
  statusCode: 404,
  data: utf8.encode(jsonEncode({'message': 'Visit encounter not found.'})),
  requestOptions: RequestOptions(path: '/visits/visit-123/pdf'),
),
// expect NotFoundException with message 'Visit encounter not found.'
```

### M2. The interceptor JSON-decodes arbitrarily large byte bodies

`utf8.decode` and `jsonDecode` run on any `List<int>` error body, which could be megabytes of binary. Guard on size and content type:

```dart
if (data is List<int> && data.length <= 64 * 1024 &&
    (response.headers.value('content-type') ?? '').contains('json')) { ... }
```

Also clarify whether the interceptor's `onError` already converts errors to `AppException`. If it does, the repository's `on DioException catch → parseDioException` parses the error twice. Confirm that `parseDioException` unwraps `e.error is AppException` first.

### M3. Duplicated repository methods

`getVisitPdf` and `getCasePdf` are identical apart from the path and message. Collapse them into one helper:

```dart
Future<Uint8List> _downloadPdf(String path, String emptyMsg, {CancelToken? cancelToken}) async {
  try {
    final r = await _apiClient.get<List<int>>(path, cancelToken: cancelToken, options: _pdfOptions);
    return _validatePdf(r, emptyMsg);
  } on DioException catch (e) {
    throw ErrorInterceptor.parseDioException(e);
  }
}
```

### M4. Domain return type should be `Uint8List`

The method returns `List<int>`, then the UI calls `Uint8List.fromList(bytes)`. With `ResponseType.bytes` the data is already a `Uint8List`, so this is a full extra copy of the PDF on the UI isolate. Return `Uint8List` from the interface.

### M5. `Printing.layoutPdf` result and platform support are ignored

- It returns a `bool`; `false` means the user cancelled or printing failed.
- On devices with no print service it can throw `PlatformException`.
- Consider checking `(await Printing.info()).canPrint`. If printing isn't available, fall back to `Printing.sharePdf(bytes: ..., filename: ...)`.
- Offer a "Share" option anyway. On mobile, sharing to WhatsApp or email is likely the primary use case.

### M6. Widget tests don't test interaction

- The visit-detail test is named "interacts cleanly" but never taps anything.
- The `getCasePdf` and `getVisitPdf` stubs are dead code.
- Missing cases:
  - Tap → loading spinner → repo called once (double-tap guard).
  - Repo throws `ConnectionException` → localized snackbar.
  - Repo throws a non-`AppException` → generic message; raw `toString` is not shown.
  - Unsynced entity → button disabled (after B1).
- This requires abstracting `Printing` (H1) or mocking the `net.nfet.printing` method channel.

### M7. Scope creep

The `conflict_resolver` and `dose_validators` changes are unrelated to PDF export and are security- and data-integrity-sensitive. Split them into separate PRs, each with dedicated tests:

- sticky payload is preserved on upsert,
- security rows survive `_clearQuarantine`,
- null-reason rows are cleared,
- timezone parsing matrix.

---

## 🔵 Low / Nits

- **Unused key:** `generatingPdf` is added in all locales but never used. Either use it (tooltip or semantics label on the spinner) or remove it.
- **Accessibility:** the loading `CircularProgressIndicator` has no `Semantics` label, so screen readers announce nothing. Wrap it in `Semantics(label: l10n.generatingPdf, child: ...)`.
- **Filename sanitizing:** `RegExp(r'[^\w\-]')` is ASCII-only in Dart, so an Arabic `caseNumber` becomes `Case_______Dossier.pdf`. An empty case number becomes `Case__Dossier.pdf`. Fall back to the short ID when the sanitized value is empty or all underscores.
- **AppBar crowding:** the visit AppBar now holds edit, PDF, and a status chip. On narrow devices, especially in RTL, verify there's no overflow, or move the export into an overflow `PopupMenuButton`.
- **Test style:** `expect(() => repo.getVisitPdf(...), throwsA(...))` should be `await expectLater(repo.getVisitPdf(...), throwsA(...))`. That makes ordering deterministic and avoids leaking futures between tests.

---

## Recommended Merge Gate

1. B1–B4 resolved: sync-state gating, PDF validation, required `ApiClient`, null-safe quarantine clearing.
2. H2 (path encoding) and H3 (localized, sanitized error messages).
3. `dose_validators` and `conflict_resolver` changes split out or individually tested.
4. Tap-flow widget tests plus a byte-body error interceptor test.
