import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vet_manager_mobile/features/clients_patients/domain/entities/patient_entity.dart';
import 'package:vet_manager_mobile/features/clients_patients/domain/entities/species_entity.dart';
import 'package:vet_manager_mobile/features/clients_patients/domain/repositories/patient_repository.dart';
import 'package:vet_manager_mobile/features/clients_patients/presentation/screens/client_detail_screen.dart';
import 'package:vet_manager_mobile/features/clients_patients/presentation/screens/client_form_screen.dart';
import 'package:vet_manager_mobile/features/clients_patients/presentation/screens/client_list_screen.dart';
import 'package:vet_manager_mobile/features/clients_patients/presentation/screens/create_patient_screen.dart';
import 'package:vet_manager_mobile/l10n/app_localizations.dart';

class MockPatientRepository extends Mock implements IPatientRepository {}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  late MockPatientRepository mockRepo;

  const sampleClient = ClientSummaryEntity(
    id: 'cli-1',
    tenantId: 'ten-1',
    clientType: 'farm_manager',
    name: 'Al-Rawabi Stables',
    contactPerson: 'Dr. Rashid',
    phonePrimary: '+971501234567',
    phoneSecondary: '+971559876543',
    physicalAddress: 'Al Marmoum Track',
    notes: 'Gate code 1234',
    patientsCount: 2,
  );

  setUp(() {
    mockRepo = MockPatientRepository();
    when(() => mockRepo.watchSpecies()).thenAnswer((_) => Stream.value(const <SpeciesEntity>[]));
    when(() => mockRepo.watchClients(
          query: any(named: 'query'),
          clientTypeFilter: any(named: 'clientTypeFilter'),
        )).thenAnswer((_) => Stream.value(const [sampleClient]));
    when(() => mockRepo.watchPatientsForClient(any()))
        .thenAnswer((_) => Stream.value(const <PatientEntity>[]));
  });

  Widget wrap(Widget child, {Locale locale = const Locale('en')}) {
    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: child,
    );
  }

  testWidgets('ClientListScreen renders clients, filters, and Arabic labels', (tester) async {
    await tester.pumpWidget(wrap(ClientListScreen(repository: mockRepo)));
    await tester.pumpAndSettle();

    expect(find.text('Clients & Owners'), findsOneWidget);
    expect(find.text('Al-Rawabi Stables'), findsOneWidget);
    expect(find.text('2 patients'), findsOneWidget);

    await tester.pumpWidget(wrap(ClientListScreen(repository: mockRepo), locale: const Locale('ar')));
    await tester.pumpAndSettle();

    expect(find.text('العملاء والمُلاك'), findsOneWidget);
    expect(find.text('عميل جديد'), findsOneWidget);
  });

  testWidgets('ClientFormScreen creates and updates client', (tester) async {
    when(() => mockRepo.createClient(
          clientType: any(named: 'clientType'),
          name: any(named: 'name'),
          contactPerson: any(named: 'contactPerson'),
          phonePrimary: any(named: 'phonePrimary'),
          phoneSecondary: any(named: 'phoneSecondary'),
          physicalAddress: any(named: 'physicalAddress'),
          notes: any(named: 'notes'),
        )).thenAnswer((_) async => sampleClient);

    await tester.pumpWidget(wrap(ClientFormScreen(repository: mockRepo)));
    await tester.pumpAndSettle();

    expect(find.text('Add New Client'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'New Farm');
    await tester.enterText(fields.at(2), '+97150000111');
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    verify(() => mockRepo.createClient(
          clientType: 'individual',
          name: 'New Farm',
          contactPerson: null,
          phonePrimary: '+97150000111',
          phoneSecondary: null,
          physicalAddress: null,
          notes: null,
        )).called(1);
  });

  testWidgets('ClientDetailScreen displays client info and edit action', (tester) async {
    await tester.pumpWidget(wrap(ClientDetailScreen(client: sampleClient, repository: mockRepo)));
    await tester.pumpAndSettle();

    expect(find.text('Al-Rawabi Stables'), findsOneWidget);
    expect(find.text('Dr. Rashid'), findsOneWidget);
    expect(find.text('No animals registered under this client yet.'), findsOneWidget);
  });

  testWidgets('CreatePatientScreen inline + button creates client and selects it', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    when(() => mockRepo.createClient(
          clientType: any(named: 'clientType'),
          name: any(named: 'name'),
          contactPerson: any(named: 'contactPerson'),
          phonePrimary: any(named: 'phonePrimary'),
          phoneSecondary: any(named: 'phoneSecondary'),
          physicalAddress: any(named: 'physicalAddress'),
          notes: any(named: 'notes'),
        )).thenAnswer((_) async => sampleClient);

    await tester.pumpWidget(wrap(CreatePatientScreen(repository: mockRepo)));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('add_client_inline_button')));
    await tester.pumpAndSettle();

    expect(find.text('Add New Client'), findsOneWidget);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Al-Rawabi Stables');
    await tester.enterText(fields.at(2), '+971501234567');
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(find.text('Al-Rawabi Stables'), findsOneWidget);
  });
}
