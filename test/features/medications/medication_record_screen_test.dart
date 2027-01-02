import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vet_manager_mobile/database/app_database.dart';
import 'package:vet_manager_mobile/database/daos/medication_schedule_dao.dart';
import 'package:vet_manager_mobile/features/medications/data/medication_schedule_repository.dart';
import 'package:vet_manager_mobile/features/medications/presentation/screens/medication_record_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class _FakeMedicationScheduleRepository implements IMedicationScheduleRepository {
  final List<MedicationOrderWithDoses> orders;

  _FakeMedicationScheduleRepository(this.orders);

  @override
  Stream<List<MedicationOrderWithDoses>> watchAllClinicOrders() =>
      Stream.value(orders);

  @override
  Stream<List<MedicationOrderWithDoses>> watchOrdersForCase(String caseId) =>
      Stream.value(orders.where((o) => o.order.caseId == caseId).toList());

  @override
  Future<List<MedicationOrderWithDoses>> getActiveOrdersForPatient(String patientId) async =>
      orders.where((o) => o.order.patientId == patientId && o.order.status == 'active').toList();

  @override
  Future<List<InventoryProductData>> getAvailableProducts() async => const [];

  @override
  Future<MedicationOrderWithDoses> createCourse({
    required String caseId,
    required String patientId,
    required String productId,
    required String productName,
    required String baseUnit,
    required String doseAmountBaseUnits,
    required String frequency,
    required int durationDays,
    String? route,
    String? visitId,
    String? instructions,
    String localeCode = 'en',
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> administerDose({
    required String doseId,
    String? visitId,
    String? clinicalNotes,
  }) async {}

  @override
  Future<void> skipDose({
    required String doseId,
    required String reason,
  }) async {}

  @override
  Future<void> discontinueOrder({
    required String orderId,
    required String reason,
  }) async {}

  @override
  Future<void> reconcileReminders({String? localeCode}) async {}
}

MedicationOrderWithDoses _buildOrder({
  required String id,
  required String caseId,
  required String caseNumber,
  required String patientName,
  required String productName,
  required String prescriberName,
  String prescriberId = 'vet-1',
  String status = 'active',
  int durationDays = 5,
  int totalDoses = 20,
  bool hasOverdue = false,
}) {
  final now = DateTime.now().toUtc();
  final order = MedicationOrderData(
    id: id,
    tenantId: 'tenant-1',
    caseId: caseId,
    patientId: 'patient-$id',
    productId: 'prod-$id',
    productName: productName,
    baseUnit: 'ml',
    prescribedByUserId: prescriberId,
    prescribedByName: prescriberName,
    doseAmountBaseUnits: '10',
    route: 'IM',
    frequency: 'q6h',
    intervalHours: 6,
    durationDays: durationDays,
    totalDoses: totalDoses,
    startedAt: now.subtract(const Duration(days: 1)),
    status: status,
    createdAt: now,
    updatedAt: now,
    syncStatus: 'synced',
  );

  final doses = <ScheduledDoseData>[
    ScheduledDoseData(
      id: 'dose-1-$id',
      tenantId: 'tenant-1',
      medicationOrderId: id,
      caseId: caseId,
      patientId: 'patient-$id',
      productId: 'prod-$id',
      sequenceNumber: 1,
      scheduledAt: now.subtract(const Duration(days: 1)),
      status: 'administered',
      createdAt: now,
      updatedAt: now,
      syncStatus: 'synced',
    ),
    if (hasOverdue)
      ScheduledDoseData(
        id: 'dose-2-$id',
        tenantId: 'tenant-1',
        medicationOrderId: id,
        caseId: caseId,
        patientId: 'patient-$id',
        productId: 'prod-$id',
        sequenceNumber: 2,
        scheduledAt: now.subtract(const Duration(hours: 2)),
        status: 'pending',
        createdAt: now,
        updatedAt: now,
        syncStatus: 'synced',
      ),
  ];

  return MedicationOrderWithDoses(
    order: order,
    doses: doses,
    caseNumber: caseNumber,
    patientName: patientName,
    patientSpecies: 'Equine',
    casePrimaryVetId: prescriberId,
  );
}

void main() {
  testWidgets('MedicationRecordScreen displays courses, filters, scope, KPIs, and navigates on tap',
      (WidgetTester tester) async {
    final activeOrder = _buildOrder(
      id: 'order-1',
      caseId: 'case-1',
      caseNumber: 'CAS-101',
      patientName: 'Stormy',
      productName: 'Amoxicillin LA',
      prescriberName: 'Dr. John Miller',
      prescriberId: 'vet-1',
      status: 'active',
      hasOverdue: true,
    );
    final otherVetActiveOrder = _buildOrder(
      id: 'order-3',
      caseId: 'case-3',
      caseNumber: 'CAS-303',
      patientName: 'Shadow',
      productName: 'Meloxicam',
      prescriberName: 'Dr. Sara',
      prescriberId: 'vet-2',
      status: 'active',
      hasOverdue: false,
    );
    final completedOrder = _buildOrder(
      id: 'order-2',
      caseId: 'case-2',
      caseNumber: 'CAS-202',
      patientName: 'Bella',
      productName: 'Flunixin',
      prescriberName: 'Dr. Sara',
      prescriberId: 'vet-2',
      status: 'completed',
      durationDays: 7,
      totalDoses: 7,
    );

    String? tappedCaseId;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('ar')],
        home: MedicationRecordScreen(
          repository: _FakeMedicationScheduleRepository([
            activeOrder,
            otherVetActiveOrder,
            completedOrder,
          ]),
          currentUserId: 'vet-1',
          onOpenCase: (caseId) => tappedCaseId = caseId,
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Default status filter is 'active' and scope is 'all' -> Stormy & Shadow visible, Bella hidden
    expect(find.text('Stormy'), findsOneWidget);
    expect(find.text('Shadow'), findsOneWidget);
    expect(find.text('CAS-101'), findsOneWidget);
    expect(find.text('Amoxicillin LA'), findsOneWidget);
    expect(find.textContaining('Dr. John Miller'), findsOneWidget);
    expect(find.text('Bella'), findsNothing);

    // Switch scope to 'My Plan' -> Shadow (vet-2) is hidden, Stormy (vet-1) remains
    await tester.tap(find.text('My Plan'));
    await tester.pumpAndSettle();
    expect(find.text('Stormy'), findsOneWidget);
    expect(find.text('Shadow'), findsNothing);

    // Switch back to 'All Clinic'
    await tester.tap(find.text('All Clinic'));
    await tester.pumpAndSettle();
    expect(find.text('Shadow'), findsOneWidget);

    // Tap 'Overdue Only' chip -> only Stormy (hasOverdue: true) remains
    await tester.tap(find.text('Overdue Only'));
    await tester.pumpAndSettle();
    expect(find.text('Stormy'), findsOneWidget);
    expect(find.text('Shadow'), findsNothing);

    // Tap 'Completed Courses' KPI card -> switches to completed courses (Bella)
    await tester.tap(find.text('Completed Courses'));
    await tester.pumpAndSettle();
    expect(find.text('Bella'), findsOneWidget);
    expect(find.text('Stormy'), findsNothing);

    // Switch to All Statuses & search filters down to Bella
    await tester.tap(find.text('All Statuses'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Flunixin');
    await tester.pumpAndSettle();
    expect(find.text('Bella'), findsOneWidget);
    expect(find.text('Stormy'), findsNothing);

    // Tap Bella row -> triggers onOpenCase with case-2
    await tester.tap(find.text('Bella'));
    await tester.pumpAndSettle();
    expect(tappedCaseId, 'case-2');
  });
}
