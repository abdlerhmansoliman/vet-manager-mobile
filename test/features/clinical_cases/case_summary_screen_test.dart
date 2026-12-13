import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/features/clinical_cases/domain/entities/case_full_summary_entity.dart';
import 'package:vet_manager_mobile/features/clinical_cases/presentation/screens/case_summary_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

void main() {
  Widget buildTestApp(Widget child, {Locale locale = const Locale('en')}) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    );
  }

  testWidgets('CaseSummaryScreen renders all 4 offline summary blocks without merging checks', (tester) async {
    final summary = CaseFullSummaryEntity(
      caseId: 'case-1',
      caseNumber: 'CASE-2026-001',
      status: 'open',
      priority: 'urgent',
      patientName: 'Sahara',
      patientSpecies: 'Equine',
      clientName: 'Al-Noor Stables',
      vitalColumns: [
        CaseSummaryVitalColumn(
          columnKey: 'v1_n1',
          visitId: 'v1',
          noteId: 'n1',
          visitTitle: 'Morning Admission',
          visitType: 'outpatient',
          recordedAt: DateTime(2026, 12, 10, 9, 0),
          vetName: 'Dr. John',
          temperatureC: '38.9',
          heartRateBpm: 44,
          respiratoryRate: 18,
        ),
        CaseSummaryVitalColumn(
          columnKey: 'v1_n2',
          visitId: 'v1',
          noteId: 'n2',
          visitTitle: 'Evening Re-check',
          visitType: 'outpatient',
          recordedAt: DateTime(2026, 12, 10, 18, 0),
          vetName: 'Dr. John',
          temperatureC: '38.2',
          heartRateBpm: 38,
          respiratoryRate: 14,
        ),
      ],
      medications: [
        CaseSummaryMedicationEntry(
          id: 'd1',
          visitId: 'v1',
          visitTitle: 'Morning Admission',
          productName: 'Flunixin Meglumine',
          doseAmount: '10',
          unit: 'ml',
          route: 'IV',
          administeredBy: 'Dr. John',
          administeredAt: DateTime(2026, 12, 10, 9, 15),
        ),
      ],
      mediaItems: const [],
      visits: [
        CaseSummaryVisitEntry(
          id: 'v1',
          title: 'Morning Admission',
          visitType: 'outpatient',
          status: 'completed',
          isSigned: true,
          visitDate: DateTime(2026, 12, 10, 9, 0),
          notes: [
            CaseSummaryNoteEntry(
              id: 'n1',
              vetName: 'Dr. John',
              subjective: 'Mild fever',
              objective: 'HR 44',
              assessment: 'Improving',
              plan: 'Continue NSAID',
              isSigned: true,
              createdAt: DateTime(2026, 12, 10, 9, 0),
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      buildTestApp(
        CaseSummaryScreen(
          caseId: 'case-1',
          initialSummary: summary,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Full Case Flowsheet'), findsOneWidget);
    expect(find.byKey(const Key('share_case_summary_pdf_button')), findsOneWidget);
    expect(find.text('Vitals Flowsheet (2)'), findsOneWidget);
    expect(find.text('38.9'), findsOneWidget);
    expect(find.text('38.2'), findsOneWidget);
    expect(find.text('Medications & Doses Log (1)'), findsOneWidget);
    expect(find.text('Flunixin Meglumine'), findsOneWidget);
    expect(find.text('Visual Progress Gallery (0)'), findsOneWidget);
    expect(find.text('Chronological Visits Timeline (1)'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('#1 • Morning Admission'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('#1 • Morning Admission'), findsOneWidget);
  });

  testWidgets('CaseSummaryScreen renders Arabic localization in RTL', (tester) async {
    const summary = CaseFullSummaryEntity(
      caseId: 'case-2',
      caseNumber: 'CASE-2026-002',
      status: 'open',
      priority: 'routine',
      patientName: 'Barq',
      patientSpecies: 'Equine',
      clientName: 'Farm A',
      vitalColumns: [],
      medications: [],
      mediaItems: [],
      visits: [],
    );

    await tester.pumpWidget(
      buildTestApp(
        const CaseSummaryScreen(
          caseId: 'case-2',
          initialSummary: summary,
        ),
        locale: const Locale('ar'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ملف التطور الشامل'), findsOneWidget);
    expect(find.text('مشاركة / تحميل PDF'), findsOneWidget);
  });

  testWidgets('CaseSummaryScreen handles 120 visits lazily via horizontal ListView.builder and SliverList.builder', (tester) async {
    final columns = List.generate(
      120,
      (i) => CaseSummaryVitalColumn(
        columnKey: 'col_$i',
        visitId: 'v_$i',
        noteId: 'n_$i',
        visitTitle: 'Check #${i + 1}',
        visitType: 'follow_up',
        recordedAt: DateTime(2026, 1, 1).add(Duration(days: i)),
        temperatureC: (37.5 + (i % 5) * 0.2).toStringAsFixed(1),
        heartRateBpm: 40 + (i % 10),
        respiratoryRate: 14,
      ),
    );
    final visits = List.generate(
      120,
      (i) => CaseSummaryVisitEntry(
        id: 'v_$i',
        title: 'Check #${i + 1}',
        visitType: 'follow_up',
        status: 'completed',
        isSigned: true,
        visitDate: DateTime(2026, 1, 1).add(Duration(days: i)),
        notes: const [],
      ),
    );

    final summary = CaseFullSummaryEntity(
      caseId: 'case-long',
      caseNumber: 'CASE-LONG-120',
      status: 'under_observation',
      priority: 'routine',
      patientName: 'Marathon',
      patientSpecies: 'Equine',
      clientName: 'Farm Long',
      vitalColumns: columns,
      medications: const [],
      mediaItems: const [],
      visits: visits,
    );

    await tester.pumpWidget(
      buildTestApp(
        CaseSummaryScreen(
          caseId: 'case-long',
          initialSummary: summary,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('vitals_flowsheet_horizontal_list')), findsOneWidget);
    expect(find.text('Vitals Flowsheet (120)'), findsOneWidget);
    expect(find.text('Chronological Visits Timeline (120)'), findsOneWidget);
  });
}
