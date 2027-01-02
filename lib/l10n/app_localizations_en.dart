// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'VetManager';

  @override
  String get triageBoard => 'Triage Board';

  @override
  String get patients => 'Patients';

  @override
  String get clinicalCases => 'Clinical Cases';

  @override
  String get pharmacy => 'Pharmacy';

  @override
  String get settings => 'Settings';

  @override
  String get createNewCase => 'Create New Case';

  @override
  String get startNewVisit => 'Start New Visit';

  @override
  String get recordSoapExam => 'Record SOAP Exam';

  @override
  String get appendAddendum => 'Append Addendum';

  @override
  String get signAndLock => 'Sign & Lock Visit';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get confirm => 'Confirm';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get appLanguage => 'App Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get routine => 'Routine';

  @override
  String get urgent => 'Urgent';

  @override
  String get critical => 'Critical / Emergency';

  @override
  String get criticalPriority => 'Critical';

  @override
  String get urgentPriority => 'Urgent';

  @override
  String get routinePriority => 'Routine';

  @override
  String get stable => 'Stable';

  @override
  String get observation => 'Observation';

  @override
  String get open => 'Open';

  @override
  String get closed => 'Closed';

  @override
  String get signed => 'Signed & Locked';

  @override
  String get patientName => 'Patient Name';

  @override
  String get species => 'Species';

  @override
  String get breed => 'Breed';

  @override
  String get gender => 'Gender';

  @override
  String get age => 'Age';

  @override
  String get weight => 'Weight';

  @override
  String get microchip => 'Microchip';

  @override
  String get owner => 'Owner';

  @override
  String get phone => 'Phone';

  @override
  String get allergies => 'Allergies';

  @override
  String get temperature => 'Temperature';

  @override
  String get heartRate => 'Heart Rate';

  @override
  String get respiratoryRate => 'Respiratory Rate';

  @override
  String get mucousMembrane => 'Mucous Membrane';

  @override
  String get subjective => 'Subjective (History & Complaints)';

  @override
  String get objective => 'Objective (Clinical Findings)';

  @override
  String get assessment => 'Assessment (Diagnosis)';

  @override
  String get plan => 'Plan (Treatment & Prescriptions)';

  @override
  String get offlineMode => 'Offline Mode';

  @override
  String get syncing => 'Syncing...';

  @override
  String get allChangesSynced => 'All changes synced';

  @override
  String get syncFailed => 'Sync failed';

  @override
  String get logOut => 'Log Out';

  @override
  String get medicalDisclaimer => 'Medical & Legal Disclaimer';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get all => 'All';

  @override
  String get search => 'Search';

  @override
  String get syncNow => 'Sync with Cloud';

  @override
  String get syncingData => 'Syncing cases and patient records...';

  @override
  String get triageCases => 'Triage Cases';

  @override
  String get practitionerProfile => 'Practitioner Profile';

  @override
  String get newPatient => 'New Patient';

  @override
  String get patientsDirectory => 'Patients & Clients';

  @override
  String get activePatients => 'Active Patients';

  @override
  String get offlineAnimalRegistry => 'Offline-first animal registry';

  @override
  String get searchPatientsHint => 'Search by patient, chip, ear tag, owner...';

  @override
  String get noPatientsFound => 'No patients found';

  @override
  String get noPatientsFoundDesc =>
      'No animal patients match your search criteria.';

  @override
  String get noCasesFound => 'No cases found';

  @override
  String get noCasesFoundDesc =>
      'No clinical cases found for this triage priority.';

  @override
  String get canine => 'Canine';

  @override
  String get feline => 'Feline';

  @override
  String get equine => 'Equine';

  @override
  String get bovine => 'Bovine';

  @override
  String get ovine => 'Ovine';

  @override
  String get caprine => 'Caprine';

  @override
  String get avian => 'Avian';

  @override
  String get otherSpecies => 'Other';

  @override
  String get maleNeutered => 'Male (Neutered)';

  @override
  String get maleIntact => 'Male (Intact)';

  @override
  String get femaleSpayed => 'Female (Spayed)';

  @override
  String get femaleIntact => 'Female (Intact)';

  @override
  String get unknownGender => 'Unknown';

  @override
  String get editPatientProfile => 'Edit Patient Profile';

  @override
  String get registerPatient => 'Register Patient';

  @override
  String get patientIdentity => 'Patient Identity';

  @override
  String get patientNameOrTag => 'Patient Name / Ear Tag';

  @override
  String get patientNameHint => 'e.g. Bella or EAR-104';

  @override
  String get pleaseEnterPatientName => 'Please enter patient name or ear tag';

  @override
  String get patientNameTooLong => 'Patient name cannot exceed 100 characters';

  @override
  String get breedHint => 'e.g. Golden Retriever, Holstein, Mixed';

  @override
  String get breedTooLong => 'Breed cannot exceed 100 characters';

  @override
  String get genderAndReproductiveStatus => 'Gender & Reproductive Status';

  @override
  String get ageYears => 'Age (Years)';

  @override
  String get ageHint => 'e.g. 3';

  @override
  String get enterValidAge => 'Enter valid age (0-150)';

  @override
  String get weightKg => 'Weight (kg)';

  @override
  String get weightHint => 'e.g. 12.5';

  @override
  String get enterValidWeight => 'Enter valid weight in kg';

  @override
  String get ageIsEstimated => 'Age is estimated / approximate';

  @override
  String get identificationAndMedical => 'Identification & Medical';

  @override
  String get rfidMicrochip => 'RFID Microchip Implant #';

  @override
  String get rfidMicrochipHint => '15-digit ISO 11784/11785';

  @override
  String get microchipTooLong => 'Microchip ID cannot exceed 32 characters';

  @override
  String get visualEarTagId => 'Visual Livestock Ear Tag ID';

  @override
  String get visualEarTagHint => 'e.g. TAG-402';

  @override
  String get earTagTooLong => 'Ear tag ID cannot exceed 64 characters';

  @override
  String get knownDrugAllergies => 'Known Drug Allergies';

  @override
  String get knownDrugAllergiesHint =>
      'Separate with comma: Penicillin, NSAIDs';

  @override
  String get clinicalNotesInternal => 'Clinical Notes (Internal)';

  @override
  String get clinicalNotesHint =>
      'Confidential patient observations, temperament...';

  @override
  String get medicalHistory => 'Medical History & Clinical Background';

  @override
  String get medicalHistoryHint =>
      'Prior surgeries, chronic conditions, immunizations...';

  @override
  String get ownerClientDetails => 'Owner / Client Details';

  @override
  String get clientFullName => 'Owner / Contact Name *';

  @override
  String get clientNameHint => 'e.g. John Miller';

  @override
  String get pleaseEnterClientName => 'Please enter client name';

  @override
  String get clientNameTooLong => 'Client name cannot exceed 100 characters';

  @override
  String get primaryPhone => 'Primary Phone';

  @override
  String get primaryPhoneHint => 'e.g. +1 555-0199';

  @override
  String get pleaseEnterPhone => 'Please enter contact phone';

  @override
  String get clientAddress => 'Physical Address / Farm Location';

  @override
  String get clientAddressHint => 'e.g. Barn 4, North Pasture';

  @override
  String get savePatientAndSync => 'Save Patient & Enqueue Sync';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get updatePatientProfile => 'Save Changes';

  @override
  String get reviewHighlightedFields =>
      'Please review the highlighted fields before saving.';

  @override
  String get patientSavedSuccess => 'Patient registered successfully!';

  @override
  String get patientUpdatedSuccess => 'Patient profile updated successfully!';

  @override
  String get patientDetails => 'Patient Details';

  @override
  String get demographicsAndOwner => 'Demographics & Owner';

  @override
  String get detailsAndOwner => 'Details & Owner';

  @override
  String get vitalStats => 'Vital Statistics';

  @override
  String get deletePatient => 'Delete Patient';

  @override
  String get deletePatientConfirm =>
      'Are you sure you want to remove this patient? The medical history will be preserved offline and the deletion will sync with the clinic server.';

  @override
  String get noCasesRecordedYet => 'No clinical cases recorded yet';

  @override
  String get startEncounter => 'Start Encounter';

  @override
  String get allergiesAlert => 'High-Risk Allergies';

  @override
  String get noKnownAllergies => 'No known drug allergies reported.';

  @override
  String get clientContact => 'Client Contact';

  @override
  String get address => 'Address';

  @override
  String get historyAndBackground => 'History & Clinical Background';

  @override
  String get internalNotes => 'Internal Clinical Notes';

  @override
  String get searchCasesHint => 'Search cases, complaints, patients...';

  @override
  String get activeCases => 'Active Cases';

  @override
  String get caseDetails => 'Case Details';

  @override
  String get visitsTimeline => 'Visits Timeline';

  @override
  String get chiefComplaint => 'Chief Complaint';

  @override
  String get provisionalDiagnosis => 'Provisional Diagnosis';

  @override
  String get finalDiagnosis => 'Final Diagnosis';

  @override
  String get triagePriority => 'Triage Priority';

  @override
  String get status => 'Status';

  @override
  String get editDiagnoses => 'Edit Diagnoses';

  @override
  String get closeCase => 'Close Case';

  @override
  String get reopenCase => 'Reopen Case';

  @override
  String get caseClosedNotice => 'Case marked as closed.';

  @override
  String get caseReopenedNotice => 'Case reopened.';

  @override
  String get visitDetails => 'Visit Details';

  @override
  String get soapClinicalNotes => 'SOAP Clinical Notes';

  @override
  String get administeredMedications => 'Administered Medications';

  @override
  String get diagnosticMedia => 'Diagnostic Media';

  @override
  String get administerMedication => 'Administer Medication';

  @override
  String get uploadDiagnosticMedia => 'Upload Diagnostic Media';

  @override
  String get noSoapNotesRecorded =>
      'No SOAP notes recorded for this visit yet.';

  @override
  String get noMedicationsAdministered => 'No medications administered yet.';

  @override
  String get noMediaAttached => 'No diagnostic images attached yet.';

  @override
  String get signVisitNotice =>
      'Once signed and locked, clinical exam findings cannot be altered.';

  @override
  String get signInToClinic => 'Sign In to Your Clinic';

  @override
  String get email => 'Email Address';

  @override
  String get password => 'Password';

  @override
  String get rememberMe => 'Remember Me';

  @override
  String get signIn => 'Sign In';

  @override
  String get clinicalSecurityNotice =>
      'Secured enterprise veterinary system. All clinical entries are cryptographically stamped.';

  @override
  String get staffDirectory => 'Staff Directory';

  @override
  String get addStaffMember => 'Add Staff Member';

  @override
  String get roleDoctor => 'Doctor / Veterinarian';

  @override
  String get roleTechnician => 'Veterinary Technician';

  @override
  String get roleAdmin => 'Clinic Administrator';

  @override
  String get roleReceptionist => 'Receptionist';

  @override
  String get manageClinicStaff => 'Manage Clinic Staff';

  @override
  String get practitionerNotFound => 'Practitioner profile not found';

  @override
  String get practitionerNotFoundDesc =>
      'The requested staff credentials could not be loaded.';

  @override
  String get activeStaff => 'Active Staff';

  @override
  String get suspended => 'Suspended';

  @override
  String get clinicalPractice => 'Clinical Practice';

  @override
  String get assignedPractice => 'Assigned Practice';

  @override
  String get switchClinicalPractice => 'Switch Clinical Practice';

  @override
  String get onDutyAvailability => 'On-Duty Availability';

  @override
  String get availableForTriage => 'Available for consultations & triage';

  @override
  String get unavailableForTriage => 'Off-duty / Not accepting new cases';

  @override
  String get clinicalWorkload => 'Clinical Workload';

  @override
  String get activeCasesCount => 'Active Cases';

  @override
  String get deaWitness => 'DEA Witness';

  @override
  String get authorized => 'Authorized';

  @override
  String get notApplicable => 'N/A';

  @override
  String get credentialsAndLicensure => 'Credentials & Licensure';

  @override
  String get licenseNumber => 'License Number';

  @override
  String get notOnFile => 'Not on file';

  @override
  String get deaRegistration => 'DEA Registration';

  @override
  String get clinicEmail => 'Clinic Email';

  @override
  String get directPhone => 'Direct Phone';

  @override
  String get biographyAndExperience => 'Biography & Experience';

  @override
  String get clinicalAuthorizations => 'Clinical Authorizations';

  @override
  String get prescribeRx => 'Prescribe Rx';

  @override
  String get controlledSubstances => 'Controlled Substances';

  @override
  String get surgeryClearance => 'Surgery Clearance';

  @override
  String get staffManagement => 'Staff Management';

  @override
  String get billingAndInvoicing => 'Billing & Invoicing';

  @override
  String get ownerDashboard => 'Owner Dashboard';

  @override
  String get legalAndPrivacy => 'Legal & Account Privacy';

  @override
  String get medicalAndLegalDisclaimer => 'Medical & Legal Disclaimer';

  @override
  String get medicalDisclaimerNotice =>
      'Guideline 1.4.1 & Veterinary Regulatory Notice';

  @override
  String get deletePractitionerAccount => 'Delete Practitioner Account';

  @override
  String get deleteAccountNotice =>
      'Permanently remove login credentials and data';

  @override
  String get manageClinicStaffDirectory => 'Manage Clinic Staff Directory';

  @override
  String get clinicStaffDirectory => 'Clinic Staff Directory';

  @override
  String get searchStaffHint => 'Search by name, role, email, or specialty...';

  @override
  String get allRoles => 'All Roles';

  @override
  String get allStaff => 'All Staff';

  @override
  String get roleVeterinarian => 'Veterinarians';

  @override
  String get headVets => 'Head Vets';

  @override
  String get fieldVets => 'Field Vets';

  @override
  String get vetTechs => 'Vet Techs';

  @override
  String get assistants => 'Assistants';

  @override
  String get receptionists => 'Receptionists';

  @override
  String get roleTech => 'Tech';

  @override
  String get roleReceptionistShort => 'Receptionist';

  @override
  String get roleAdminShort => 'Admin';

  @override
  String get roleIntern => 'Intern';

  @override
  String get noStaffFound => 'No staff members found';

  @override
  String get registerNewStaff => 'Register New Staff Member';

  @override
  String get editStaffMember => 'Edit Staff Member';

  @override
  String get fullName => 'Full Name';

  @override
  String get witnessPin => 'Witness PIN (4-Digits)';

  @override
  String get jobTitle => 'Job Title';

  @override
  String get specialty => 'Specialty';

  @override
  String get saveStaffMember => 'Save Staff Member';

  @override
  String get registerStaff => 'Register Staff';

  @override
  String get deleteStaffConfirm =>
      'Are you sure you want to delete this staff member?';

  @override
  String get triageSeverityLevel => 'Triage Severity Level';

  @override
  String get encounterStatus => 'Encounter Status';

  @override
  String get openStatus => 'Open';

  @override
  String get inProgressStatus => 'In Progress';

  @override
  String get underObservationStatus => 'Under Observation';

  @override
  String get closedStatus => 'Closed';

  @override
  String get clinicalVisitsAndEncounters => 'Clinical Visits & Encounters';

  @override
  String get noVisitsRecordedYet => 'No Visits Recorded Yet';

  @override
  String get noVisitsRecordedDesc =>
      'Tap below to open the first clinical visit encounter for recording SOAP examination findings, diagnostic images, medication doses, and addenda.';

  @override
  String get openInitialConsultation => 'Open Initial Consultation Visit';

  @override
  String get editChiefComplaint => 'Edit Chief Complaint';

  @override
  String get enterChiefComplaintHint => 'Enter chief complaint...';

  @override
  String get diagnosesAndHypotheses => 'Diagnoses & Hypotheses';

  @override
  String get updateDiagnoses => 'Update Diagnoses';

  @override
  String get noneEstablishedYet => 'None established yet';

  @override
  String get pendingInvestigation => 'Pending investigation/response';

  @override
  String get editVisit => 'Edit Visit';

  @override
  String get editVisitDetails => 'Edit Visit Details';

  @override
  String get visitTitle => 'Visit Title';

  @override
  String get visitType => 'Visit Type';

  @override
  String get consultation => 'Consultation';

  @override
  String get followUp => 'Follow-up';

  @override
  String get emergency => 'Emergency';

  @override
  String get surgeryRecheck => 'Surgery Re-check';

  @override
  String get routineCheckup => 'Routine Checkup';

  @override
  String get locked => 'LOCKED';

  @override
  String get active => 'Active';

  @override
  String get activeBadge => 'ACTIVE';

  @override
  String get encounterDate => 'Encounter Date';

  @override
  String get attendingClinician => 'Attending';

  @override
  String get signedAndFinalized => 'Signed & Finalized';

  @override
  String get editSoapExam => 'Edit SOAP Exam';

  @override
  String get administerDose => 'Administer Dose';

  @override
  String get signAndLockVisit => 'Sign & Lock Visit Record';

  @override
  String get soapPhysicalExam => 'SOAP Physical Examination';

  @override
  String get noSoapExamRecordedYet => 'No SOAP Exam Recorded Yet';

  @override
  String get noSoapExamDesc =>
      'Tap \"Record SOAP Exam\" above to document vitals, subjective observations, assessment, and treatment plan.';

  @override
  String get immutableAddenda => 'Immutable Addenda';

  @override
  String get noAddendaSigned => 'No addendums appended to this signed record.';

  @override
  String get addendaCanBeAppendedOnceSigned =>
      'Addendums can be appended once the encounter is signed.';

  @override
  String get startNewVisitEncounter => 'Start New Visit Encounter';

  @override
  String get encounterType => 'Encounter Type';

  @override
  String get visitTitleOrPurpose => 'Visit Title / Purpose';

  @override
  String get beginVisitEncounter => 'Begin Visit Encounter';

  @override
  String get pleaseEnterVisitTitle => 'Please enter a visit title';

  @override
  String get pleaseEnterVetName => 'Please enter attending clinician name';

  @override
  String get saveAndSignSoapNote => 'Save & Sign SOAP Note';

  @override
  String get prescribeMedication => 'Prescribe Medication / Treatment';

  @override
  String get selectMedicine => 'Select Medicine';

  @override
  String get additionalClinicalOrders =>
      'Additional Clinical Orders & Instructions';

  @override
  String get appendClinicalAddendum => 'Append Clinical Addendum';

  @override
  String get immutableMedicalRecord => 'IMMUTABLE MEDICAL RECORD';

  @override
  String get addendaNotice =>
      'Addenda are append-only. Once signed and committed, this entry cannot be altered or deleted.';

  @override
  String get signingVeterinarian => 'Signing Veterinarian';

  @override
  String get addendumObservations => 'Addendum Clinical Observations & Notes';

  @override
  String get certifyAddendum =>
      'I certify that this addendum is medically accurate and represents legal clinical documentation.';

  @override
  String get signAndCommitAddendum => 'Sign & Commit Addendum';

  @override
  String get administerMedicationImmediate => 'Administer Medication';

  @override
  String get immediateDoseAndStock =>
      'Case Encounter • Immediate Dose & Stock Deduction';

  @override
  String get dosageQuantity => 'Dosage Quantity';

  @override
  String get routeOfAdministration => 'Route of Administration';

  @override
  String get controlledSubstanceWitnessNotice =>
      'Controlled Substance: DEA witness PIN confirmation will be required.';

  @override
  String get confirmAndAdministerDose => 'Confirm & Administer Dose';

  @override
  String get professionalVeterinaryOnly => 'Professional Veterinary Use Only';

  @override
  String get professionalVeterinaryDesc =>
      'VetManager Mobile is designed strictly for licensed veterinarians, credentialed veterinary technicians, and authorized clinical staff. It is an enterprise practice management and medical charting platform and is NOT intended for animal owner self-diagnosis or non-professional clinical administration.';

  @override
  String get auxiliaryDecisionSupport =>
      'Auxiliary Decision Support & Independent Judgment';

  @override
  String get auxiliaryDecisionDesc =>
      'All calculators, triage priority indicators, radiograph viewer filters, and clinical templates provided within this application are auxiliary decision-support tools. They DO NOT replace, supersede, or override independent professional veterinary clinical judgment, comprehensive physical examination, or diagnostic laboratory testing.';

  @override
  String get dosageResponsibility =>
      'Dosage Calculation & Pharmacological Responsibility';

  @override
  String get dosageResponsibilityDesc =>
      'Before administering any medication, anesthetic agent, fluid therapy, or controlled substance, the attending licensed veterinarian is solely responsible for verifying the patient weight, drug concentration, dosage rate, and potential contraindications. Never rely solely on software calculations for patient therapy.';

  @override
  String get emergenciesNotice => 'Acute & Life-Threatening Emergencies';

  @override
  String get emergenciesDesc =>
      'In life-threatening situations, patient stabilization, immediate physical resuscitation, airway maintenance, and critical care protocols take precedence over digital documentation. Complete electronic charting only once the patient is hemodynamically stable.';

  @override
  String get recordRetentionCompliance =>
      'Statutory Record Retention & Compliance';

  @override
  String get recordRetentionDesc =>
      'Clinical progress notes, medical addenda, surgical consents, and pharmacy movement ledgers recorded in VetManager are immutable and append-only to satisfy regional veterinary statutory retention mandates and regulatory board compliance standards.';

  @override
  String get iAcknowledgeAndUnderstand => 'I Acknowledge & Understand';

  @override
  String get confirmDeletion => 'Confirm Deletion';

  @override
  String get confirmDeletionMessage =>
      'Are you absolutely sure you want to permanently delete your practitioner account? All active sessions will be terminated immediately.';

  @override
  String get permanentlyDelete => 'Permanently Delete';

  @override
  String get accountDeletedSuccess =>
      'Your practitioner account has been deleted successfully.';

  @override
  String get deleteAccountWarningTitle => 'Irreversible Action';

  @override
  String get deleteAccountWarningDesc =>
      'Deleting your practitioner account will permanently revoke your access, invalidate all active sessions, and remove your credentials. Clinical medical records you authored will remain archived according to statutory compliance requirements.';

  @override
  String get deleteAccountCheckbox =>
      'I understand that this action is permanent and cannot be undone.';

  @override
  String get deleteAccountPasswordPrompt =>
      'Enter your current password to authorize deletion:';

  @override
  String get camel => 'Camel';

  @override
  String get addSpecies => 'Add Species';

  @override
  String get newSpecies => 'New Species';

  @override
  String get enterSpeciesName => 'Enter Species Name';

  @override
  String get speciesNameHint => 'e.g. Camel, Falcon, Rabbit...';

  @override
  String get speciesAddedSuccessfully => 'Species added successfully';

  @override
  String get exportVisitPdf => 'Export Visit PDF';

  @override
  String get exportCasePdf => 'Export Case Dossier PDF';

  @override
  String get generatingPdf => 'Generating PDF...';

  @override
  String get pdfExportNoConnection =>
      'Network connection required to generate PDF report';

  @override
  String get pdfExportNotSynced =>
      'Please sync this record before exporting PDF';

  @override
  String get pdfExportFailedGeneric =>
      'Unable to generate PDF report. Please try again.';

  @override
  String get pdfExportUnavailable => 'PDF export is currently unavailable';

  @override
  String get selectInventoryMedication =>
      'Please select a medication from clinic inventory';

  @override
  String get searchInventoryMedicationHint =>
      'Search clinic inventory by name or SKU...';

  @override
  String get noInventoryProductsSynced =>
      'No inventory products synced yet. Sync with the server or add products on the web portal.';

  @override
  String stockAvailableLabel(String qty, String unit) {
    return 'Stock: $qty $unit';
  }

  @override
  String get attendingVeterinarian => 'Attending Veterinarian';

  @override
  String get assignAttendingDoctor => 'Assign attending doctor...';

  @override
  String get searchDoctorHint => 'Search doctor by name or role...';

  @override
  String get autoAssignToMe => 'Auto-assign to me';

  @override
  String get noMatchingDoctors => 'No matching doctors found.';

  @override
  String get reassignDoctor => 'Reassign Doctor';

  @override
  String get notifications => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get noNotificationsSubtitle =>
      'Case assignments, stock alerts, and sync updates will appear here.';

  @override
  String get lowStockAlertThreshold => 'Low Stock Alert Threshold';

  @override
  String get lowStockThresholdHint =>
      'Minimum base units (ml, g, piece) before alert. Set to 0 to disable.';

  @override
  String get lowStockDisabled => 'Disabled';

  @override
  String get lowStockThresholdUpdated => 'Low-stock alert threshold updated';

  @override
  String get lowStockThresholdInvalid =>
      'Please enter a valid number (0 or greater)';

  @override
  String get viewAction => 'View';

  @override
  String get syncRejectionDetails => 'Sync Rejection Details';

  @override
  String get inventoryAlertDetails => 'Inventory Alert Details';

  @override
  String get batchExpiryDetails => 'Batch Expiry Details';

  @override
  String get remainingStockLabel => 'Remaining Stock';

  @override
  String get thresholdLabel => 'Alert Threshold';

  @override
  String get batchNumberLabel => 'Batch Number';

  @override
  String get expirationDateLabel => 'Expiration Date';

  @override
  String get reasonLabel => 'Reason';

  @override
  String get targetRecordLabel => 'Record';

  @override
  String get fullCaseFlowsheet => 'Full Case Flowsheet';

  @override
  String get shareOrDownloadPdf => 'Share / Download PDF';

  @override
  String get vitalsFlowsheet => 'Vitals Flowsheet';

  @override
  String get medicationsAndDosesLog => 'Medications & Doses Log';

  @override
  String get visualProgressGallery => 'Visual Progress Gallery';

  @override
  String get chronologicalVisitsTimeline => 'Chronological Visits Timeline';

  @override
  String get vitalMetricLabel => 'Vital Metric';

  @override
  String get temperatureCelsiusLabel => 'Temperature (°C)';

  @override
  String get heartRateBpmLabel => 'Heart Rate (bpm)';

  @override
  String get respiratoryRateBpmLabel => 'Respiratory Rate (rpm)';

  @override
  String get bodyConditionScoreLabel => 'BCS';

  @override
  String get painScoreLabel => 'Pain Score';

  @override
  String get noVitalsRecorded =>
      'No visits or vitals recorded for this case yet.';

  @override
  String get noMedicationsRecorded =>
      'No medications administered for this case yet.';

  @override
  String get noMediaRecorded =>
      'No diagnostic images recorded for this case yet.';

  @override
  String get noVisitsRecorded => 'No visits recorded for this case yet.';

  @override
  String get signedLabel => 'Signed';

  @override
  String get offlineModeBadge => 'Offline Ready';

  @override
  String get generalCaseCheck => 'General Case Check';

  @override
  String get visitTypeOutpatient => 'Outpatient';

  @override
  String get visitTypeInpatient => 'Inpatient';

  @override
  String get visitTypeFollowUp => 'Follow Up';

  @override
  String get visitTypeConsultation => 'Consultation';

  @override
  String get visitTypeEmergency => 'Emergency';

  @override
  String get visitTypeSurgery => 'Surgery';

  @override
  String get visitTypeFieldFarm => 'Field Farm Visit';

  @override
  String get careSettingInpatient => 'Inpatient';

  @override
  String get careSettingOutpatient => 'Outpatient';

  @override
  String get careSettingFieldFarm => 'Field / Farm';

  @override
  String get crtSecondsLabel => 'CRT (sec)';

  @override
  String get mucousMembraneLabel => 'Mucous Membrane';

  @override
  String get generalAttitudeLabel => 'General Attitude';

  @override
  String get appetiteLabel => 'Appetite';

  @override
  String get equineSpecializedExam =>
      'Equine Specialized Exam (GI, Resp & Lameness)';

  @override
  String get respiratoryCheckLabel => 'Respiratory Check';

  @override
  String get gutSoundsLabel => 'Gut Sounds';

  @override
  String get digestiveDisorderLabel => 'Digestive Disorder';

  @override
  String get gutCommentLabel => 'Gut Comment';

  @override
  String get movementLabel => 'Movement';

  @override
  String get degreeOfLamenessLabel => 'Degree of Lameness (AAEP)';

  @override
  String get lameOnLabel => 'Lame On';

  @override
  String get digitalPulseLabel => 'Digital Pulse';

  @override
  String get lamenessCommentLabel => 'Lameness Comment';

  @override
  String get historySubjectiveLabel => 'History (Subjective)';

  @override
  String get notesObjectiveLabel => 'Notes (Objective)';

  @override
  String get diagnosisAssessmentLabel => 'Diagnosis (Assessment)';

  @override
  String get treatmentPlanLabel => 'Treatment Plan';

  @override
  String get examPinkMoist => 'Pink & Moist';

  @override
  String get examPale => 'Pale';

  @override
  String get examCongested => 'Congested / Red';

  @override
  String get examToxicLine => 'Toxic Line';

  @override
  String get examIcteric => 'Icteric';

  @override
  String get examCyanotic => 'Cyanotic';

  @override
  String get examBar => 'BAR (Bright & Alert)';

  @override
  String get examQar => 'QAR (Quiet)';

  @override
  String get examDepressed => 'Depressed';

  @override
  String get examObtunded => 'Obtunded';

  @override
  String get examAnxious => 'Anxious / Colicky';

  @override
  String get examNormal => 'Normal';

  @override
  String get examReduced => 'Reduced';

  @override
  String get examAnorexic => 'Anorexic / Off Feed';

  @override
  String get reproductive => 'Reproductive';

  @override
  String get reproductiveCases => 'Reproductive Cases';

  @override
  String get newReproductiveCase => 'New Reproductive Case';

  @override
  String get editReproductiveCase => 'Edit Reproductive Case';

  @override
  String get reproductiveVisit => 'Reproductive Visit';

  @override
  String get firstVisitMain => '1st Visit (Main)';

  @override
  String get addVisit => 'Add Visit';

  @override
  String get reproCycleType => 'Cycle Type';

  @override
  String get reproCycleBreedingTracking => 'Breeding & Follicle Tracking';

  @override
  String get reproCyclePregnancyCheck => 'Pregnancy Check';

  @override
  String get reproCyclePostpartumInfertility => 'Postpartum / Infertility';

  @override
  String get reproCycleEmbryoTransfer => 'Embryo Transfer';

  @override
  String get reproStatus => 'Status';

  @override
  String get reproStatusMonitoring => 'Monitoring';

  @override
  String get reproStatusInseminated => 'Inseminated';

  @override
  String get reproStatusPregnant => 'Pregnant';

  @override
  String get reproNonPregnant => 'Non-Pregnant';

  @override
  String get reproStatusEmpty => 'Empty / Open';

  @override
  String get reproStatusDelivered => 'Delivered';

  @override
  String get reproStatusClosed => 'Closed';

  @override
  String get reproStatusCancelled => 'Cancelled';

  @override
  String get reproBreedingMethod => 'Breeding Method';

  @override
  String get reproMethodNatural => 'Natural';

  @override
  String get reproMethodFreshAi => 'Fresh AI';

  @override
  String get reproMethodCooledAi => 'Cooled AI';

  @override
  String get reproMethodFrozenAi => 'Frozen AI';

  @override
  String get reproSireLabel => 'Sire / Stallion';

  @override
  String get reproInseminationDate => 'Insemination Date';

  @override
  String get reproExpectedDeliveryDate => 'Expected Delivery Date';

  @override
  String get reproRightOvary => 'R. Ovary';

  @override
  String get reproLeftOvary => 'L. Ovary';

  @override
  String get reproUterineEdema => 'Uterine Edema';

  @override
  String get reproHyperEdema => 'Hyper-edema';

  @override
  String get reproCervix => 'Cervix';

  @override
  String get reproCervixClosed => 'Closed';

  @override
  String get reproCervixSemiClosed => 'Semi-Closed';

  @override
  String get reproCervixOpen => 'Open';

  @override
  String get reproCervixSemiOpen => 'Semi-open';

  @override
  String get reproCervixRigid => 'Rigid';

  @override
  String get reproCervixRelaxed => 'Relaxed';

  @override
  String get reproUterineTone => 'Uterine Tone';

  @override
  String get reproToneFair => 'Fair';

  @override
  String get reproToneGood => 'Good';

  @override
  String get reproTonePoor => 'Poor';

  @override
  String get reproUterus => 'Uterus';

  @override
  String get reproInseminationAdvice => 'Insemination Time Advice';

  @override
  String get reproAdviceAsap => 'As soon as possible';

  @override
  String get reproAdviceTonight => 'Tonight';

  @override
  String get reproAdviceTomorrowMorning => 'Tomorrow morning';

  @override
  String get reproAdviceTomorrowEvening => 'Tomorrow evening';

  @override
  String get reproAdviceDayAfterMorning => 'The day after tomorrow (morning)';

  @override
  String get reproAdviceDayAfterEvening => 'The day after tomorrow (evening)';

  @override
  String get reproAdvice3DaysLater => '3 days later';

  @override
  String get reproAdvice4DaysLater => '4 days later';

  @override
  String get reproUltrasoundImages => 'Ultrasound Images';

  @override
  String get reproNextVisit => 'Next Visit';

  @override
  String get reproDueToday => 'Due Today';

  @override
  String get reproOverdueRechecks => 'Overdue Rechecks';

  @override
  String get reproActiveMonitoring => 'Active Monitoring';

  @override
  String get reproConfirmedPregnant => 'Confirmed Pregnant';

  @override
  String get reproCycleProgression => 'Cycle Progression';

  @override
  String get reproMedicationNotes => 'Medication Notes';

  @override
  String get reproSignAndLock => 'Sign & Lock';

  @override
  String get reproSignedAndLocked => 'Signed & Locked';

  @override
  String get reproExportPdf => 'Export PDF';

  @override
  String get reproNoCasesYet => 'No reproductive cases recorded yet.';

  @override
  String get reproNoVisitsYet => 'No visits recorded yet.';

  @override
  String get reproSelectFemalePatient => 'Select female patient';

  @override
  String get reproAutoEddHint => 'Leave blank to auto-calculate by species';

  @override
  String get reproSaveVisit => 'Save Visit';

  @override
  String get reproUploadUltrasound => 'Upload Ultrasound';

  @override
  String get reproAdministerDose => 'Administer Dose';

  @override
  String get clients => 'Clients';

  @override
  String get clientsDirectory => 'Clients & Owners';

  @override
  String get manageClientsSubtitle =>
      'Pet owners, stables, and livestock accounts';

  @override
  String get newClient => 'New Client';

  @override
  String get addNewClient => 'Add New Client';

  @override
  String get editClient => 'Edit Client';

  @override
  String get clientDetails => 'Client Details';

  @override
  String get searchClientsHint =>
      'Search by client name, phone, or contact person...';

  @override
  String get clientType => 'Client Classification';

  @override
  String get individualOwner => 'Individual Owner';

  @override
  String get farmManager => 'Farm Manager';

  @override
  String get livestockEnterprise => 'Livestock Enterprise';

  @override
  String get contactPerson => 'Contact Person';

  @override
  String get contactPersonHint => 'e.g. Stable Manager or Representative';

  @override
  String get secondaryPhone => 'Secondary Phone';

  @override
  String get secondaryPhoneHint => 'e.g. +971 55 987 6543';

  @override
  String get clientNotes => 'Account & Handling Notes';

  @override
  String get clientNotesHint =>
      'Biosecurity notes, gate access, or billing preferences...';

  @override
  String get selectClient => 'Select Owner / Client';

  @override
  String get selectClientHint => 'Tap to select registered client...';

  @override
  String get pleaseSelectClient => 'Please select an owner / client';

  @override
  String get noClientsYet => 'No clients in this clinic yet';

  @override
  String noClientsMatching(String query) {
    return 'No clients matching \"$query\"';
  }

  @override
  String get noClientsEmptySubtitle =>
      'Tap \"+ New Client\" below to register your first owner or farm account.';

  @override
  String get clientSavedSuccess => 'Client saved and queued for sync!';

  @override
  String get clientUpdatedSuccess => 'Client updated and queued for sync!';

  @override
  String get registeredPatients => 'Registered Patients';

  @override
  String get noPatientsForClient =>
      'No animals registered under this client yet.';

  @override
  String get addPatientForClient => 'Add Animal';

  @override
  String patientsCountLabel(int count) {
    return '$count patients';
  }

  @override
  String get changeClient => 'Change';

  @override
  String get tapToSelectClient => 'Tap to choose client or + to add new';

  @override
  String get phoneMinLengthError =>
      'Phone number must be at least 3 characters';

  @override
  String get phoneMaxLengthError => 'Phone number cannot exceed 32 characters';

  @override
  String get addressMaxLengthError => 'Address cannot exceed 255 characters';

  @override
  String get medicationScheduleTab => 'Medication Schedule';

  @override
  String get addMedicationCourse => 'Add Medication Course';

  @override
  String get startMedicationCourse => 'Start Medication Course';

  @override
  String get firstDoseAdministeredNowHint =>
      'First dose is administered now; remaining doses are scheduled automatically.';

  @override
  String get activeMedicationsOnPatient =>
      'Active Medications Already Prescribed';

  @override
  String get selectMedication => 'Medication / Product';

  @override
  String get doseQuantityLabel => 'Dose Quantity';

  @override
  String get routeLabel => 'Route';

  @override
  String get frequencyLabel => 'Frequency';

  @override
  String get durationDaysLabel => 'Duration (Days)';

  @override
  String get instructionsLabel => 'Instructions / Notes';

  @override
  String get freqOnce => 'Single Dose (Once)';

  @override
  String get freqQ6h => 'Every 6 Hours (q6h)';

  @override
  String get freqQ8h => 'Every 8 Hours (q8h)';

  @override
  String get freqQ12h => 'Every 12 Hours (q12h)';

  @override
  String get freqQ24h => 'Once Daily (q24h)';

  @override
  String get freqQ48h => 'Every 48 Hours (q48h)';

  @override
  String get startCourseAndGiveFirst => 'Start Course & Give Dose #1';

  @override
  String get noMedicationCoursesYet => 'No medication courses prescribed yet.';

  @override
  String get administerNow => 'Administer';

  @override
  String get skipDose => 'Skip';

  @override
  String get stopCourse => 'Stop Course';

  @override
  String get doseStatusPending => 'Pending';

  @override
  String get doseStatusOverdue => 'Overdue';

  @override
  String get doseStatusAdministered => 'Administered';

  @override
  String get doseStatusSkipped => 'Skipped';

  @override
  String get doseStatusCancelled => 'Cancelled';

  @override
  String get courseStatusActive => 'Active';

  @override
  String get courseStatusCompleted => 'Completed';

  @override
  String get courseStatusDiscontinued => 'Discontinued';

  @override
  String get confirmAdministerDose => 'Confirm Dose Administration';

  @override
  String get skipReasonLabel => 'Reason for Skipping';

  @override
  String get stopCourseReasonLabel => 'Reason for Stopping Course';

  @override
  String get reasonRequired => 'Please enter a reason.';

  @override
  String get medicationCourseCreated =>
      'Medication course started & dose #1 logged.';

  @override
  String get scheduledDoseAdministered => 'Scheduled dose administered.';

  @override
  String get scheduledDoseSkipped => 'Scheduled dose marked as skipped.';

  @override
  String get medicationCourseStopped => 'Medication course stopped.';

  @override
  String get medicationRemindersSettings => 'Medication Dose Reminders';

  @override
  String get medicationRemindersHint =>
      'Alert before scheduled doses & daily shift times';

  @override
  String get remindBeforeDoseMinutes => 'Remind Before Dose (Minutes)';

  @override
  String get dailyShiftReminderTimes => 'Daily Shift Reminder Times';

  @override
  String get addReminderTime => 'Add Time';

  @override
  String get medicationRemindersUpdated =>
      'Medication reminder settings updated.';

  @override
  String get doseAmountRequired => 'Enter a dose > 0';

  @override
  String get durationDaysRangeError => 'Enter 1–90 days';

  @override
  String get medicationLabel => 'Medication';

  @override
  String get doseNotPendingError => 'This scheduled dose is no longer pending.';

  @override
  String get medicationOrderNotActiveError =>
      'This medication course is no longer active.';

  @override
  String get medicationActionFailedError =>
      'Could not complete this medication action. Please try again.';

  @override
  String get clinicalPlanTab => 'Plan';

  @override
  String get clinicalPlanTitle => 'Clinical Care Plan';

  @override
  String get todayLabel => 'Today';

  @override
  String get myPlanScope => 'My Plan';

  @override
  String get allClinicScope => 'All Clinic';

  @override
  String get scheduleTaskShort => 'Add Task';

  @override
  String get scheduleCareTask => 'Schedule Care Task';

  @override
  String get noClinicalPlanItems =>
      'No clinical tasks or scheduled visits for this day.';

  @override
  String casesCountLabel(int count) {
    return '$count Cases';
  }

  @override
  String pendingTasksCountLabel(int count) {
    return '$count Pending';
  }

  @override
  String completedTasksCountLabel(int count) {
    return '$count Done';
  }

  @override
  String pendingMedsBadge(int count) {
    return '$count Meds';
  }

  @override
  String get reproductiveFollowupsTitle => 'Reproductive Follow-ups';

  @override
  String get openCase => 'Open Case';

  @override
  String get openVisit => 'Open Visit';

  @override
  String get freeIncluded => 'Free / Included';

  @override
  String get markCompleted => 'Mark Completed';

  @override
  String get rescheduleLabel => 'Reschedule';

  @override
  String get skipLabel => 'Skip';

  @override
  String get cancelSeriesLabel => 'Cancel Series';

  @override
  String get cancelSeriesTitle => 'Cancel Remaining Series';

  @override
  String get cancelSeriesConfirm =>
      'Cancel all remaining pending tasks in this recurring series?';

  @override
  String get confirmCancelSeries => 'Cancel Series';

  @override
  String get completeCareTask => 'Complete Care Task';

  @override
  String get invoicePriceLabel => 'Invoice Price';

  @override
  String get completionNotesOptional => 'Completion Notes (Optional)';

  @override
  String get skipCareTask => 'Skip Care Task';

  @override
  String get confirmSkip => 'Confirm Skip';

  @override
  String get clinicalCaseLabel => 'Clinical Case';

  @override
  String get clinicServiceOptional => 'Clinic Service (Optional)';

  @override
  String get customTaskManual => 'Custom Task (Manual Entry)';

  @override
  String get careTaskTitle => 'Task Title';

  @override
  String get requiredField => 'This field is required.';

  @override
  String get categoryLabel => 'Category';

  @override
  String get priceLabel => 'Price';

  @override
  String get optionalTime => 'Time (Optional)';

  @override
  String get recurrenceLabel => 'Recurrence';

  @override
  String get occurrencesLabel => 'Count';

  @override
  String get notesOptional => 'Notes (Optional)';

  @override
  String get selectCaseRequired => 'Please select an active clinical case.';

  @override
  String get careCategoryWoundCare => 'Wound Care / Dressing';

  @override
  String get careCategoryClinicalCheck => 'Clinical Check';

  @override
  String get careCategoryFollowUp => 'Follow-up Exam';

  @override
  String get careCategorySurgery => 'Surgery / Suturing';

  @override
  String get careCategorySutureRemoval => 'Suture Removal';

  @override
  String get careCategoryLabSample => 'Lab Sample';

  @override
  String get careCategoryImaging => 'Ultrasound / Imaging';

  @override
  String get careCategoryVaccination => 'Vaccination';

  @override
  String get careCategoryOther => 'Other';

  @override
  String get recurrenceOnce => 'One-time';

  @override
  String get recurrenceDaily => 'Daily';

  @override
  String get recurrenceEvery2Days => 'Every 2 Days';

  @override
  String get recurrenceEvery3Days => 'Every 3 Days';

  @override
  String get recurrenceWeekly => 'Weekly';

  @override
  String get careTaskStatusPending => 'Pending';

  @override
  String get careTaskStatusCompleted => 'Completed';

  @override
  String get careTaskStatusSkipped => 'Skipped';

  @override
  String get careTaskStatusCancelled => 'Cancelled';

  @override
  String get visitDateAndTime => 'Visit Date & Time';

  @override
  String get carePlanRemindersToggle => 'Clinical Care Plan Reminders';

  @override
  String get billingFoundationsTitle => 'Billing Foundations';

  @override
  String get suppliersTitle => 'Suppliers';

  @override
  String get taxesTitle => 'Taxes';

  @override
  String get discountsTitle => 'Discounts';

  @override
  String get addSupplier => 'Add Supplier';

  @override
  String get editSupplier => 'Edit Supplier';

  @override
  String get saveSupplier => 'Save Supplier';

  @override
  String get supplierName => 'Supplier Name';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get emailLabel => 'Email';

  @override
  String get taxNumber => 'Tax Number';

  @override
  String get addressLabel => 'Address';

  @override
  String get notesLabel => 'Notes';

  @override
  String get searchSuppliersHint => 'Search suppliers...';

  @override
  String get noSuppliersFound => 'No suppliers found';

  @override
  String get supplierSaved => 'Supplier saved';

  @override
  String get supplierArchived => 'Supplier archived';

  @override
  String get addTax => 'Add Tax';

  @override
  String get editTax => 'Edit Tax';

  @override
  String get saveTax => 'Save Tax';

  @override
  String get taxName => 'Tax Name';

  @override
  String get taxRatePercent => 'Rate (%)';

  @override
  String get noTaxesFound => 'No tax rules found';

  @override
  String get taxSaved => 'Tax saved';

  @override
  String get taxArchived => 'Tax archived';

  @override
  String get addDiscount => 'Add Discount';

  @override
  String get editDiscount => 'Edit Discount';

  @override
  String get saveDiscount => 'Save Discount';

  @override
  String get discountName => 'Discount Name';

  @override
  String get discountType => 'Type';

  @override
  String get discountValue => 'Value';

  @override
  String get discountPercentage => 'Percentage';

  @override
  String get discountFixedAmount => 'Fixed Amount';

  @override
  String get noDiscountsFound => 'No discount rules found';

  @override
  String get discountSaved => 'Discount saved';

  @override
  String get discountArchived => 'Discount archived';

  @override
  String get billingScopeLabel => 'Scope';

  @override
  String get billingScopeAll => 'All';

  @override
  String get billingScopeBoth => 'Sales & Purchases';

  @override
  String get billingScopeSales => 'Sales Only';

  @override
  String get billingScopePurchases => 'Purchases Only';

  @override
  String get activeLabel => 'Active';

  @override
  String get inactiveLabel => 'Inactive';

  @override
  String get archiveAction => 'Archive';

  @override
  String get requiredFieldError => 'This field is required';

  @override
  String get invalidNumberError => 'Enter a valid number';

  @override
  String get percentageRangeError => 'Percentage must be between 0 and 100';

  @override
  String get nonNegativeNumberError => 'Value must be 0 or greater';

  @override
  String get purchasesTitle => 'Purchase Invoices';

  @override
  String get newPurchaseTitle => 'New Purchase Invoice';

  @override
  String get editPurchaseTitle => 'Edit Purchase Invoice';

  @override
  String get purchaseDetailTitle => 'Purchase Invoice';

  @override
  String get searchPurchasesHint => 'Search invoice # or supplier...';

  @override
  String get allFilter => 'All';

  @override
  String get purchaseStatusDraft => 'Draft';

  @override
  String get purchaseStatusPosted => 'Posted';

  @override
  String get purchaseStatusCancelled => 'Cancelled';

  @override
  String get paymentStatusUnpaid => 'Unpaid';

  @override
  String get paymentStatusPartial => 'Partial';

  @override
  String get paymentStatusPaid => 'Paid';

  @override
  String get noPurchasesFound => 'No purchase invoices found';

  @override
  String get itemsCountLabel => 'items';

  @override
  String get retryAction => 'Retry';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get deleteAction => 'Delete';

  @override
  String get saveAction => 'Save';

  @override
  String get deleteDraftTitle => 'Delete Draft';

  @override
  String get deleteDraftConfirm =>
      'Are you sure you want to delete this draft invoice?';

  @override
  String get purchasePostedSuccess =>
      'Purchase invoice posted and stock received';

  @override
  String get purchaseSavedSuccess => 'Purchase invoice saved as draft';

  @override
  String get purchaseDeletedSuccess => 'Draft purchase invoice deleted';

  @override
  String get postAndReceiveAction => 'Post & Receive Stock';

  @override
  String get recordPaymentAction => 'Record Payment';

  @override
  String get paymentAmount => 'Payment Amount';

  @override
  String get paymentExceedsRemainingError => 'Amount exceeds remaining balance';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get paymentMethodCash => 'Cash';

  @override
  String get paymentMethodBankTransfer => 'Bank Transfer';

  @override
  String get paymentMethodCard => 'Card';

  @override
  String get paymentMethodCheck => 'Check';

  @override
  String get referenceNumber => 'Reference Number';

  @override
  String get paymentRecordedSuccess => 'Payment recorded successfully';

  @override
  String get invoiceItemsTitle => 'Invoice Items';

  @override
  String get taxLabel => 'Tax';

  @override
  String get expiryDateLabel => 'Expiry Date';

  @override
  String get paymentsHistoryTitle => 'Payments History';

  @override
  String get noPaymentsRecorded => 'No payments recorded yet';

  @override
  String get invoiceDateLabel => 'Invoice Date';

  @override
  String get subtotalLabel => 'Subtotal';

  @override
  String get discountLabel => 'Discount';

  @override
  String get totalAmountLabel => 'Total Amount';

  @override
  String get paidAmountLabel => 'Paid Amount';

  @override
  String get remainingBalanceLabel => 'Remaining Balance';

  @override
  String get searchMedicationHint => 'Search medication by name or SKU...';

  @override
  String get supplierRequiredError => 'Please select a supplier';

  @override
  String get invoiceItemsRequiredError => 'Please add at least one item';

  @override
  String get batchAndExpiryRequiredError =>
      'Batch number and expiry date are required to post';

  @override
  String get selectSupplierHint => 'Select Supplier';

  @override
  String get supplierInvoiceNumberLabel => 'Supplier Invoice #';

  @override
  String get addMedicationAction => 'Add Medication';

  @override
  String get noItemsAddedYet => 'No items added yet. Tap Add Medication above.';

  @override
  String get splitBatchAction => '+ Split Batch';

  @override
  String get qtyContainersLabel => 'Qty (Containers)';

  @override
  String get unitPriceLabel => 'Container Price';

  @override
  String get autoBatchAction => 'Auto';

  @override
  String get noTaxOption => 'No Tax (0%)';

  @override
  String get savedDiscountRuleLabel => 'Saved Discount Rule';

  @override
  String get manualDiscountOption => 'None / Manual Discount';

  @override
  String get discountTypeLabel => 'Discount Type';

  @override
  String get noDiscountOption => 'No Discount';

  @override
  String get discountFixed => 'Fixed Amount';

  @override
  String get initialPaymentLabel => 'Initial Payment (Applied when Posted)';

  @override
  String get saveAsDraftAction => 'Save as Draft';

  @override
  String get saveAndPostAction => 'Save & Post';

  @override
  String get paymentStatusLabel => 'Payment Status';

  @override
  String get deferredUnpaidLabel => 'Deferred (Unpaid)';

  @override
  String get paymentDueDateLabel => 'Due Date';

  @override
  String get inventoryProductsTitle => 'Pharmacy & Products';

  @override
  String get searchProductsHint => 'Search product by name or SKU...';

  @override
  String get noProductsFound => 'No products found';

  @override
  String get productDetailsTitle => 'Product Details';

  @override
  String get editProductTitle => 'Edit Product';

  @override
  String get currentBalanceLabel => 'Current Balance';

  @override
  String get reorderPointLabel => 'Reorder Point';

  @override
  String get defaultTaxLabel => 'Default Tax';

  @override
  String get defaultPurchasePriceLabel => 'Default Purchase Price';

  @override
  String get sellingPriceLabel => 'Selling Price';

  @override
  String get contentPerContainerLabel => 'Content / Container';

  @override
  String get packageDescriptionLabel => 'Package Description';

  @override
  String get baseUnitLabel => 'Base Unit';

  @override
  String get skuLabel => 'SKU / Code';

  @override
  String get productNameLabel => 'Product Name';

  @override
  String get recentMovementsTitle => 'Recent Stock Movements';

  @override
  String get noMovementsRecorded => 'No movements recorded yet';

  @override
  String get productUpdatedSuccess => 'Product updated successfully';

  @override
  String get lowStockLabel => 'Low Stock';

  @override
  String get movementStockIntake => 'Stock Intake';

  @override
  String get movementDispense => 'Dispense';

  @override
  String get movementDoseAdministered => 'Dose Administered';

  @override
  String get movementWasteDiscard => 'Waste / Discard';

  @override
  String get movementAuditAdjustment => 'Audit Adjustment';

  @override
  String get movementTransfer => 'Transfer';

  @override
  String get salesInvoicesTitle => 'Sales Invoices';

  @override
  String get casesPendingBilling => 'Pending Cases';

  @override
  String get newSalesInvoice => 'New Sale';

  @override
  String get editSalesInvoice => 'Edit Sales Invoice';

  @override
  String get searchSalesHint => 'Invoice #, client, or case #...';

  @override
  String get invoiceStatusDraft => 'Draft';

  @override
  String get invoiceStatusPosted => 'Posted';

  @override
  String get noSalesInvoicesYet => 'No sales invoices yet';

  @override
  String get noCasesPendingBilling => 'No cases pending billing';

  @override
  String get unbilledItemsLabel => 'unbilled item(s)';

  @override
  String get billCaseAction => 'Bill Case';

  @override
  String get salesFormValidationError =>
      'Select a client and add at least one item.';

  @override
  String get salesInvoiceSavedSuccess => 'Sales invoice saved as draft';

  @override
  String get salesInvoicePostedSuccess => 'Sales invoice posted successfully';

  @override
  String get clientLabel => 'Client';

  @override
  String get patientLabel => 'Patient';

  @override
  String get caseLabel => 'Case';

  @override
  String get dateLabel => 'Date';

  @override
  String get addServiceAction => 'Add Service';

  @override
  String get addPharmacyBoxAction => 'Add Medicine';

  @override
  String get quantityLabel => 'Quantity';

  @override
  String get noTaxLabel => 'No Tax (0%)';

  @override
  String get noneLabel => 'None';

  @override
  String get paidInFullLabel => 'Paid in Full';

  @override
  String get partialPaymentLabel => 'Partial Payment';

  @override
  String get grandTotalLabel => 'Grand Total';

  @override
  String get saveDraftAction => 'Save Draft';

  @override
  String get postInvoiceAction => 'Post Invoice';

  @override
  String get amountLabel => 'Amount';

  @override
  String get paymentMethodLabel => 'Payment Method';

  @override
  String get pharmacySaleAction => 'Pharmacy Sale';

  @override
  String get clinicalInvoiceLabel => 'Clinical Invoice';

  @override
  String get allTypesFilter => 'All Types';

  @override
  String get clinicalTypeLabel => 'Clinical';

  @override
  String get pharmacyTypeLabel => 'Pharmacy';

  @override
  String get walkInCustomerLabel => 'Walk-in Customer';

  @override
  String get registeredClientLabel => 'Registered Client';

  @override
  String get customerNameOptionalLabel => 'Customer Name (Optional)';

  @override
  String get customerPhoneOptionalLabel => 'Customer Phone (Optional)';

  @override
  String get customerLabel => 'Customer';

  @override
  String get purchaseReturnsTitle => 'Purchase Returns';

  @override
  String get newPurchaseReturn => 'New Purchase Return';

  @override
  String get invoiceLinkedReturn => 'Invoice-Linked';

  @override
  String get standaloneReturn => 'Standalone';

  @override
  String get returnDateLabel => 'Return Date';

  @override
  String get returnReasonLabel => 'Return Reason';

  @override
  String get sealedStockLabel => 'Sealed';

  @override
  String get maxReturnableLabel => 'Max';

  @override
  String get expiredLabel => 'Expired';

  @override
  String get creditAppliedLabel => 'Credit Applied';

  @override
  String get refundableAmountLabel => 'Refundable';

  @override
  String get refundedAmountLabel => 'Refunded';

  @override
  String get remainingRefundLabel => 'Remaining Refund';

  @override
  String get recordRefundAction => 'Record Refund';

  @override
  String get postAndDeductAction => 'Post & Deduct Stock';

  @override
  String get settledStatus => 'Settled';

  @override
  String get partiallyReturnedLabel => 'Partially Returned';

  @override
  String get fullyReturnedLabel => 'Fully Returned';

  @override
  String get createReturnAction => 'Create Return';

  @override
  String get returnedAmountLabel => 'Returned';

  @override
  String get netTotalLabel => 'Net Total';

  @override
  String get linkedReturnsLabel => 'Linked Returns';

  @override
  String get noPurchaseReturns => 'No purchase returns found.';

  @override
  String get selectPurchaseInvoicePrompt => 'Select a posted purchase invoice';

  @override
  String get addBatchToReturnPrompt => 'Add sealed batch to return';

  @override
  String get purchaseReturnSavedSuccess => 'Purchase return saved.';

  @override
  String get purchaseReturnPostedSuccess =>
      'Purchase return posted and stock deducted.';

  @override
  String get purchaseReturnDeletedSuccess => 'Purchase return deleted.';

  @override
  String get refundRecordedSuccess => 'Refund payment recorded.';

  @override
  String get stockAdjustmentsTitle => 'Stock Adjustments';

  @override
  String get newStockAdjustment => 'New Stock Adjustment';

  @override
  String get openingStockType => 'Opening Stock';

  @override
  String get increaseType => 'Increase';

  @override
  String get decreaseType => 'Decrease';

  @override
  String get noStockAdjustments => 'No stock adjustments recorded yet.';

  @override
  String get adjustmentReasonRequiredLabel => 'Reason (Required)';

  @override
  String get stockAdjustmentSavedSuccess => 'Stock adjustment recorded.';

  @override
  String get clientAttachmentsTitle => 'Client Attachments';

  @override
  String get clientAttachmentsSubtitle =>
      'Images and PDF documents attached to this client.';

  @override
  String get addAttachmentAction => 'Add Attachment';

  @override
  String get noClientAttachments =>
      'No attachments uploaded for this client yet.';

  @override
  String get cameraSourceLabel => 'Camera';

  @override
  String get gallerySourceLabel => 'Gallery';

  @override
  String get pdfDocumentSourceLabel => 'PDF';

  @override
  String get attachmentTitleOptionalLabel => 'Title (Optional)';

  @override
  String get attachmentTitleHint =>
      'e.g. National ID, Contract, Medical History PDF';

  @override
  String get uploadAttachmentAction => 'Upload Attachment';

  @override
  String get uploadingAttachment => 'Uploading...';

  @override
  String get clientAttachmentUploadedSuccess =>
      'Client attachment uploaded successfully.';

  @override
  String get clientAttachmentDeletedSuccess =>
      'Client attachment deleted successfully.';

  @override
  String get deleteAttachmentTitle => 'Delete Attachment';

  @override
  String get deleteAttachmentConfirm =>
      'Are you sure you want to delete this attachment?';

  @override
  String get pdfDocumentLabel => 'PDF Document';

  @override
  String get imageAttachmentLabel => 'Image';

  @override
  String get pendingSyncLabel => 'Pending Sync';

  @override
  String get unableToOpenPdf => 'Unable to open PDF document.';

  @override
  String get unableToPickFile => 'Unable to select file.';

  @override
  String get caseNotesLabel => 'Case Note / Handover Instructions';

  @override
  String get caseNotesHint =>
      'Add important instructions or context for doctors working on this case...';

  @override
  String get medicationRecordTitle => 'Medication Record (MAR)';

  @override
  String get medicationRecordSubtitle =>
      'Clinic-wide medication courses, schedules & prescribers';

  @override
  String get activeCoursesLabel => 'Active Courses';

  @override
  String get overdueDosesLabel => 'Overdue Doses';

  @override
  String get dueTodayLabel => 'Due Today';

  @override
  String get completedCoursesLabel => 'Completed Courses';

  @override
  String get searchMedicationRecordHint =>
      'Search patient, case #, medication, or doctor...';

  @override
  String get allStatusesLabel => 'All Statuses';

  @override
  String get allSchedulesLabel => 'All Schedules';

  @override
  String get overdueOnlyLabel => 'Overdue Only';

  @override
  String get fromToLabel => 'From → To';

  @override
  String get prescribedByLabel => 'Prescribed by';

  @override
  String get noMedicationRecordMatches =>
      'No medication courses match your current filters.';

  @override
  String get medFreqOnce => 'Single Dose';

  @override
  String get medFreqQ6h => 'Every 6h (4x/day)';

  @override
  String get medFreqQ8h => 'Every 8h (3x/day)';

  @override
  String get medFreqQ12h => 'Every 12h (2x/day)';

  @override
  String get medFreqQ24h => 'Once Daily';

  @override
  String get medFreqQ48h => 'Every 48h';

  @override
  String get medStatusActive => 'Active';

  @override
  String get medStatusCompleted => 'Completed';

  @override
  String get medStatusDiscontinued => 'Discontinued';

  @override
  String durationDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String overdueCountBadge(int count) {
    return '$count overdue';
  }

  @override
  String get nextDueLabel => 'Next due';

  @override
  String get menuTab => 'Menu';

  @override
  String get menuSectionBilling => 'Billing & Invoices';

  @override
  String get menuSectionServicesAndInventory => 'Services & Inventory';

  @override
  String get menuSectionClinicalAndAccount => 'Clinical & Account';

  @override
  String get clinicServicesTitle => 'Services & Pricing';

  @override
  String get addClinicService => 'Add Service';

  @override
  String get editClinicService => 'Edit Service';

  @override
  String get saveClinicService => 'Save Service';

  @override
  String get clinicServiceSaved => 'Clinic service saved successfully.';

  @override
  String get clinicServiceArchived => 'Clinic service archived.';

  @override
  String get archiveClinicServiceConfirmTitle => 'Archive Service';

  @override
  String get archiveClinicServiceConfirmMessage =>
      'Are you sure you want to archive this service? Existing invoices and care tasks will not be affected.';

  @override
  String get searchServicesHint => 'Search by service name or code...';

  @override
  String get noClinicServicesFound => 'No clinic services found.';

  @override
  String get serviceNameLabel => 'Service Name';

  @override
  String get serviceCodeLabel => 'Code (Optional)';

  @override
  String get defaultPriceLabel => 'Default Price';

  @override
  String get serviceCategoryLabel => 'Category';

  @override
  String get freeIncludedLabel => 'Free / Included';

  @override
  String get serviceDescriptionLabel => 'Description (Optional)';

  @override
  String get allCategoriesFilter => 'All';

  @override
  String get clinicSopsTitle => 'Instructions & SOPs';

  @override
  String get sopDueForReview => 'Due for Review';

  @override
  String get sopNewDocument => 'New Document';

  @override
  String get sopEditDocument => 'Edit Document';

  @override
  String get sopSearchHint => 'Search by title, code, or keyword...';

  @override
  String get sopTypeSops => 'SOPs';

  @override
  String get sopTypeInstructions => 'Instructions';

  @override
  String get sopTypeInstructionBadge => 'Instruction';

  @override
  String get sopAllStatuses => 'All Statuses';

  @override
  String get sopStatusActive => 'Active';

  @override
  String get sopStatusDraft => 'Draft';

  @override
  String get sopStatusArchived => 'Archived';

  @override
  String get sopNoDocumentsFound => 'No instructions or SOPs found.';

  @override
  String get sopReviewDueBadge => 'Review Due';

  @override
  String get sopAcknowledged => 'Acknowledged';

  @override
  String get sopPendingRead => 'Pending Read';

  @override
  String get sopAcknowledgeRead => 'Acknowledge Read';

  @override
  String get sopAcknowledgeSuccess => 'Read receipt recorded.';

  @override
  String get sopApproveAndPublish => 'Approve & Publish';

  @override
  String get sopApproveSuccess => 'Document approved and published.';

  @override
  String get sopArchiveConfirmTitle => 'Archive Document?';

  @override
  String get sopArchiveConfirmMessage =>
      'This will archive the document from active clinic references.';

  @override
  String get sopExportPdf => 'Export PDF';

  @override
  String get sopPinned => 'Pinned';

  @override
  String get sopEffectiveDate => 'Effective Date';

  @override
  String get sopReviewDate => 'Review Date';

  @override
  String get sopResponsiblePerson => 'Responsible Person';

  @override
  String get sopApprovedBy => 'Approved By';

  @override
  String get sopInstructionDetails => 'Instruction Details';

  @override
  String get sopPurpose => 'Purpose';

  @override
  String get sopScope => 'Scope';

  @override
  String get sopRolesResponsibilities => 'Roles & Responsibilities';

  @override
  String get sopProcedureSteps => 'Procedure Steps';

  @override
  String get sopAddStep => 'Add Step';

  @override
  String get sopStepPhase => 'Step / Phase';

  @override
  String get sopStepDescription => 'Step description';

  @override
  String get sopSafetyNotes => 'Patient Safety & Risk Considerations';

  @override
  String get sopFormsChecklists => 'Forms & Checklists';

  @override
  String get sopAttachments => 'Attachments';

  @override
  String get sopNoAttachments => 'No attachments yet.';

  @override
  String get sopVersionHistory => 'Version History';

  @override
  String get sopTitleLabel => 'Document Title';

  @override
  String get sopCodeLabel => 'Code (optional)';

  @override
  String get sopStatusLabel => 'Status';

  @override
  String get sopCategoryLabel => 'Category';

  @override
  String get sopTagsLabel => 'Keywords (comma-separated)';

  @override
  String get sopPinToTop => 'Pin to Top';

  @override
  String get sopAdvancedSections => 'Advanced Governance Sections';

  @override
  String get sopRegulatoryReferences => 'Regulatory References';

  @override
  String get sopRecordsDocumentation => 'Records & Documentation';

  @override
  String get sopMonitoringReview => 'Monitoring & Review';

  @override
  String get sopCompliance => 'Compliance';

  @override
  String get sopVersioning => 'Versioning';

  @override
  String get sopKeepVersion => 'Keep current version';

  @override
  String get sopMinorBump => 'Minor bump';

  @override
  String get sopMajorBump => 'Major bump';

  @override
  String get sopChangeSummary => 'Change Summary';

  @override
  String get galleryOption => 'Photo from Gallery';

  @override
  String get pdfOption => 'PDF Document';

  @override
  String get uploadAction => 'Upload';

  @override
  String get sopCatClinical => 'Clinical';

  @override
  String get sopCatSurgery => 'Surgery';

  @override
  String get sopCatEmergency => 'Emergency';

  @override
  String get sopCatHygiene => 'Hygiene & Sterilization';

  @override
  String get sopCatPharmacy => 'Pharmacy';

  @override
  String get sopCatReception => 'Reception';

  @override
  String get sopCatLaboratory => 'Laboratory';

  @override
  String get sopCatAdministrative => 'Administrative';

  @override
  String get sopCatGeneral => 'General';

  @override
  String get sopApplicableSpecies => 'Applicable Species (comma-separated)';

  @override
  String get sopAddRole => 'Add Role';

  @override
  String get sopRoleTitle => 'Role / Title';

  @override
  String get sopRoleResponsibility => 'Responsibilities';

  @override
  String get sopStaffAcknowledgements => 'Staff Acknowledgements';

  @override
  String get sopNoAcknowledgementsYet =>
      'No staff acknowledgements recorded yet.';

  @override
  String get sopExpirationDate => 'Expiration Date';

  @override
  String get sopAddChecklistItem => 'Add Checklist Item';

  @override
  String get sopChecklistTitle => 'Form / Checklist';

  @override
  String get sopChecklistNotes => 'Notes';
}
