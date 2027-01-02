import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'VetManager'**
  String get appTitle;

  /// No description provided for @triageBoard.
  ///
  /// In en, this message translates to:
  /// **'Triage Board'**
  String get triageBoard;

  /// No description provided for @patients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get patients;

  /// No description provided for @clinicalCases.
  ///
  /// In en, this message translates to:
  /// **'Clinical Cases'**
  String get clinicalCases;

  /// No description provided for @pharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get pharmacy;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @createNewCase.
  ///
  /// In en, this message translates to:
  /// **'Create New Case'**
  String get createNewCase;

  /// No description provided for @startNewVisit.
  ///
  /// In en, this message translates to:
  /// **'Start New Visit'**
  String get startNewVisit;

  /// No description provided for @recordSoapExam.
  ///
  /// In en, this message translates to:
  /// **'Record SOAP Exam'**
  String get recordSoapExam;

  /// No description provided for @appendAddendum.
  ///
  /// In en, this message translates to:
  /// **'Append Addendum'**
  String get appendAddendum;

  /// No description provided for @signAndLock.
  ///
  /// In en, this message translates to:
  /// **'Sign & Lock Visit'**
  String get signAndLock;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @routine.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get routine;

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @critical.
  ///
  /// In en, this message translates to:
  /// **'Critical / Emergency'**
  String get critical;

  /// No description provided for @criticalPriority.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get criticalPriority;

  /// No description provided for @urgentPriority.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgentPriority;

  /// No description provided for @routinePriority.
  ///
  /// In en, this message translates to:
  /// **'Routine'**
  String get routinePriority;

  /// No description provided for @stable.
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get stable;

  /// No description provided for @observation.
  ///
  /// In en, this message translates to:
  /// **'Observation'**
  String get observation;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @signed.
  ///
  /// In en, this message translates to:
  /// **'Signed & Locked'**
  String get signed;

  /// No description provided for @patientName.
  ///
  /// In en, this message translates to:
  /// **'Patient Name'**
  String get patientName;

  /// No description provided for @species.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get species;

  /// No description provided for @breed.
  ///
  /// In en, this message translates to:
  /// **'Breed'**
  String get breed;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @microchip.
  ///
  /// In en, this message translates to:
  /// **'Microchip'**
  String get microchip;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @allergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergies;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @heartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get heartRate;

  /// No description provided for @respiratoryRate.
  ///
  /// In en, this message translates to:
  /// **'Respiratory Rate'**
  String get respiratoryRate;

  /// No description provided for @mucousMembrane.
  ///
  /// In en, this message translates to:
  /// **'Mucous Membrane'**
  String get mucousMembrane;

  /// No description provided for @subjective.
  ///
  /// In en, this message translates to:
  /// **'Subjective (History & Complaints)'**
  String get subjective;

  /// No description provided for @objective.
  ///
  /// In en, this message translates to:
  /// **'Objective (Clinical Findings)'**
  String get objective;

  /// No description provided for @assessment.
  ///
  /// In en, this message translates to:
  /// **'Assessment (Diagnosis)'**
  String get assessment;

  /// No description provided for @plan.
  ///
  /// In en, this message translates to:
  /// **'Plan (Treatment & Prescriptions)'**
  String get plan;

  /// No description provided for @offlineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode'**
  String get offlineMode;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get syncing;

  /// No description provided for @allChangesSynced.
  ///
  /// In en, this message translates to:
  /// **'All changes synced'**
  String get allChangesSynced;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncFailed;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @medicalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Medical & Legal Disclaimer'**
  String get medicalDisclaimer;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync with Cloud'**
  String get syncNow;

  /// No description provided for @syncingData.
  ///
  /// In en, this message translates to:
  /// **'Syncing cases and patient records...'**
  String get syncingData;

  /// No description provided for @triageCases.
  ///
  /// In en, this message translates to:
  /// **'Triage Cases'**
  String get triageCases;

  /// No description provided for @practitionerProfile.
  ///
  /// In en, this message translates to:
  /// **'Practitioner Profile'**
  String get practitionerProfile;

  /// No description provided for @newPatient.
  ///
  /// In en, this message translates to:
  /// **'New Patient'**
  String get newPatient;

  /// No description provided for @patientsDirectory.
  ///
  /// In en, this message translates to:
  /// **'Patients & Clients'**
  String get patientsDirectory;

  /// No description provided for @activePatients.
  ///
  /// In en, this message translates to:
  /// **'Active Patients'**
  String get activePatients;

  /// No description provided for @offlineAnimalRegistry.
  ///
  /// In en, this message translates to:
  /// **'Offline-first animal registry'**
  String get offlineAnimalRegistry;

  /// No description provided for @searchPatientsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by patient, chip, ear tag, owner...'**
  String get searchPatientsHint;

  /// No description provided for @noPatientsFound.
  ///
  /// In en, this message translates to:
  /// **'No patients found'**
  String get noPatientsFound;

  /// No description provided for @noPatientsFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'No animal patients match your search criteria.'**
  String get noPatientsFoundDesc;

  /// No description provided for @noCasesFound.
  ///
  /// In en, this message translates to:
  /// **'No cases found'**
  String get noCasesFound;

  /// No description provided for @noCasesFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'No clinical cases found for this triage priority.'**
  String get noCasesFoundDesc;

  /// No description provided for @canine.
  ///
  /// In en, this message translates to:
  /// **'Canine'**
  String get canine;

  /// No description provided for @feline.
  ///
  /// In en, this message translates to:
  /// **'Feline'**
  String get feline;

  /// No description provided for @equine.
  ///
  /// In en, this message translates to:
  /// **'Equine'**
  String get equine;

  /// No description provided for @bovine.
  ///
  /// In en, this message translates to:
  /// **'Bovine'**
  String get bovine;

  /// No description provided for @ovine.
  ///
  /// In en, this message translates to:
  /// **'Ovine'**
  String get ovine;

  /// No description provided for @caprine.
  ///
  /// In en, this message translates to:
  /// **'Caprine'**
  String get caprine;

  /// No description provided for @avian.
  ///
  /// In en, this message translates to:
  /// **'Avian'**
  String get avian;

  /// No description provided for @otherSpecies.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherSpecies;

  /// No description provided for @maleNeutered.
  ///
  /// In en, this message translates to:
  /// **'Male (Neutered)'**
  String get maleNeutered;

  /// No description provided for @maleIntact.
  ///
  /// In en, this message translates to:
  /// **'Male (Intact)'**
  String get maleIntact;

  /// No description provided for @femaleSpayed.
  ///
  /// In en, this message translates to:
  /// **'Female (Spayed)'**
  String get femaleSpayed;

  /// No description provided for @femaleIntact.
  ///
  /// In en, this message translates to:
  /// **'Female (Intact)'**
  String get femaleIntact;

  /// No description provided for @unknownGender.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownGender;

  /// No description provided for @editPatientProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Patient Profile'**
  String get editPatientProfile;

  /// No description provided for @registerPatient.
  ///
  /// In en, this message translates to:
  /// **'Register Patient'**
  String get registerPatient;

  /// No description provided for @patientIdentity.
  ///
  /// In en, this message translates to:
  /// **'Patient Identity'**
  String get patientIdentity;

  /// No description provided for @patientNameOrTag.
  ///
  /// In en, this message translates to:
  /// **'Patient Name / Ear Tag'**
  String get patientNameOrTag;

  /// No description provided for @patientNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bella or EAR-104'**
  String get patientNameHint;

  /// No description provided for @pleaseEnterPatientName.
  ///
  /// In en, this message translates to:
  /// **'Please enter patient name or ear tag'**
  String get pleaseEnterPatientName;

  /// No description provided for @patientNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Patient name cannot exceed 100 characters'**
  String get patientNameTooLong;

  /// No description provided for @breedHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Golden Retriever, Holstein, Mixed'**
  String get breedHint;

  /// No description provided for @breedTooLong.
  ///
  /// In en, this message translates to:
  /// **'Breed cannot exceed 100 characters'**
  String get breedTooLong;

  /// No description provided for @genderAndReproductiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Gender & Reproductive Status'**
  String get genderAndReproductiveStatus;

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'Age (Years)'**
  String get ageYears;

  /// No description provided for @ageHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3'**
  String get ageHint;

  /// No description provided for @enterValidAge.
  ///
  /// In en, this message translates to:
  /// **'Enter valid age (0-150)'**
  String get enterValidAge;

  /// No description provided for @weightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get weightKg;

  /// No description provided for @weightHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 12.5'**
  String get weightHint;

  /// No description provided for @enterValidWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter valid weight in kg'**
  String get enterValidWeight;

  /// No description provided for @ageIsEstimated.
  ///
  /// In en, this message translates to:
  /// **'Age is estimated / approximate'**
  String get ageIsEstimated;

  /// No description provided for @identificationAndMedical.
  ///
  /// In en, this message translates to:
  /// **'Identification & Medical'**
  String get identificationAndMedical;

  /// No description provided for @rfidMicrochip.
  ///
  /// In en, this message translates to:
  /// **'RFID Microchip Implant #'**
  String get rfidMicrochip;

  /// No description provided for @rfidMicrochipHint.
  ///
  /// In en, this message translates to:
  /// **'15-digit ISO 11784/11785'**
  String get rfidMicrochipHint;

  /// No description provided for @microchipTooLong.
  ///
  /// In en, this message translates to:
  /// **'Microchip ID cannot exceed 32 characters'**
  String get microchipTooLong;

  /// No description provided for @visualEarTagId.
  ///
  /// In en, this message translates to:
  /// **'Visual Livestock Ear Tag ID'**
  String get visualEarTagId;

  /// No description provided for @visualEarTagHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. TAG-402'**
  String get visualEarTagHint;

  /// No description provided for @earTagTooLong.
  ///
  /// In en, this message translates to:
  /// **'Ear tag ID cannot exceed 64 characters'**
  String get earTagTooLong;

  /// No description provided for @knownDrugAllergies.
  ///
  /// In en, this message translates to:
  /// **'Known Drug Allergies'**
  String get knownDrugAllergies;

  /// No description provided for @knownDrugAllergiesHint.
  ///
  /// In en, this message translates to:
  /// **'Separate with comma: Penicillin, NSAIDs'**
  String get knownDrugAllergiesHint;

  /// No description provided for @clinicalNotesInternal.
  ///
  /// In en, this message translates to:
  /// **'Clinical Notes (Internal)'**
  String get clinicalNotesInternal;

  /// No description provided for @clinicalNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Confidential patient observations, temperament...'**
  String get clinicalNotesHint;

  /// No description provided for @medicalHistory.
  ///
  /// In en, this message translates to:
  /// **'Medical History & Clinical Background'**
  String get medicalHistory;

  /// No description provided for @medicalHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Prior surgeries, chronic conditions, immunizations...'**
  String get medicalHistoryHint;

  /// No description provided for @ownerClientDetails.
  ///
  /// In en, this message translates to:
  /// **'Owner / Client Details'**
  String get ownerClientDetails;

  /// No description provided for @clientFullName.
  ///
  /// In en, this message translates to:
  /// **'Owner / Contact Name *'**
  String get clientFullName;

  /// No description provided for @clientNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. John Miller'**
  String get clientNameHint;

  /// No description provided for @pleaseEnterClientName.
  ///
  /// In en, this message translates to:
  /// **'Please enter client name'**
  String get pleaseEnterClientName;

  /// No description provided for @clientNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Client name cannot exceed 100 characters'**
  String get clientNameTooLong;

  /// No description provided for @primaryPhone.
  ///
  /// In en, this message translates to:
  /// **'Primary Phone'**
  String get primaryPhone;

  /// No description provided for @primaryPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. +1 555-0199'**
  String get primaryPhoneHint;

  /// No description provided for @pleaseEnterPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter contact phone'**
  String get pleaseEnterPhone;

  /// No description provided for @clientAddress.
  ///
  /// In en, this message translates to:
  /// **'Physical Address / Farm Location'**
  String get clientAddress;

  /// No description provided for @clientAddressHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Barn 4, North Pasture'**
  String get clientAddressHint;

  /// No description provided for @savePatientAndSync.
  ///
  /// In en, this message translates to:
  /// **'Save Patient & Enqueue Sync'**
  String get savePatientAndSync;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @updatePatientProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get updatePatientProfile;

  /// No description provided for @reviewHighlightedFields.
  ///
  /// In en, this message translates to:
  /// **'Please review the highlighted fields before saving.'**
  String get reviewHighlightedFields;

  /// No description provided for @patientSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Patient registered successfully!'**
  String get patientSavedSuccess;

  /// No description provided for @patientUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Patient profile updated successfully!'**
  String get patientUpdatedSuccess;

  /// No description provided for @patientDetails.
  ///
  /// In en, this message translates to:
  /// **'Patient Details'**
  String get patientDetails;

  /// No description provided for @demographicsAndOwner.
  ///
  /// In en, this message translates to:
  /// **'Demographics & Owner'**
  String get demographicsAndOwner;

  /// No description provided for @detailsAndOwner.
  ///
  /// In en, this message translates to:
  /// **'Details & Owner'**
  String get detailsAndOwner;

  /// No description provided for @vitalStats.
  ///
  /// In en, this message translates to:
  /// **'Vital Statistics'**
  String get vitalStats;

  /// No description provided for @deletePatient.
  ///
  /// In en, this message translates to:
  /// **'Delete Patient'**
  String get deletePatient;

  /// No description provided for @deletePatientConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this patient? The medical history will be preserved offline and the deletion will sync with the clinic server.'**
  String get deletePatientConfirm;

  /// No description provided for @noCasesRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No clinical cases recorded yet'**
  String get noCasesRecordedYet;

  /// No description provided for @startEncounter.
  ///
  /// In en, this message translates to:
  /// **'Start Encounter'**
  String get startEncounter;

  /// No description provided for @allergiesAlert.
  ///
  /// In en, this message translates to:
  /// **'High-Risk Allergies'**
  String get allergiesAlert;

  /// No description provided for @noKnownAllergies.
  ///
  /// In en, this message translates to:
  /// **'No known drug allergies reported.'**
  String get noKnownAllergies;

  /// No description provided for @clientContact.
  ///
  /// In en, this message translates to:
  /// **'Client Contact'**
  String get clientContact;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @historyAndBackground.
  ///
  /// In en, this message translates to:
  /// **'History & Clinical Background'**
  String get historyAndBackground;

  /// No description provided for @internalNotes.
  ///
  /// In en, this message translates to:
  /// **'Internal Clinical Notes'**
  String get internalNotes;

  /// No description provided for @searchCasesHint.
  ///
  /// In en, this message translates to:
  /// **'Search cases, complaints, patients...'**
  String get searchCasesHint;

  /// No description provided for @activeCases.
  ///
  /// In en, this message translates to:
  /// **'Active Cases'**
  String get activeCases;

  /// No description provided for @caseDetails.
  ///
  /// In en, this message translates to:
  /// **'Case Details'**
  String get caseDetails;

  /// No description provided for @visitsTimeline.
  ///
  /// In en, this message translates to:
  /// **'Visits Timeline'**
  String get visitsTimeline;

  /// No description provided for @chiefComplaint.
  ///
  /// In en, this message translates to:
  /// **'Chief Complaint'**
  String get chiefComplaint;

  /// No description provided for @provisionalDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'Provisional Diagnosis'**
  String get provisionalDiagnosis;

  /// No description provided for @finalDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'Final Diagnosis'**
  String get finalDiagnosis;

  /// No description provided for @triagePriority.
  ///
  /// In en, this message translates to:
  /// **'Triage Priority'**
  String get triagePriority;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @editDiagnoses.
  ///
  /// In en, this message translates to:
  /// **'Edit Diagnoses'**
  String get editDiagnoses;

  /// No description provided for @closeCase.
  ///
  /// In en, this message translates to:
  /// **'Close Case'**
  String get closeCase;

  /// No description provided for @reopenCase.
  ///
  /// In en, this message translates to:
  /// **'Reopen Case'**
  String get reopenCase;

  /// No description provided for @caseClosedNotice.
  ///
  /// In en, this message translates to:
  /// **'Case marked as closed.'**
  String get caseClosedNotice;

  /// No description provided for @caseReopenedNotice.
  ///
  /// In en, this message translates to:
  /// **'Case reopened.'**
  String get caseReopenedNotice;

  /// No description provided for @visitDetails.
  ///
  /// In en, this message translates to:
  /// **'Visit Details'**
  String get visitDetails;

  /// No description provided for @soapClinicalNotes.
  ///
  /// In en, this message translates to:
  /// **'SOAP Clinical Notes'**
  String get soapClinicalNotes;

  /// No description provided for @administeredMedications.
  ///
  /// In en, this message translates to:
  /// **'Administered Medications'**
  String get administeredMedications;

  /// No description provided for @diagnosticMedia.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic Media'**
  String get diagnosticMedia;

  /// No description provided for @administerMedication.
  ///
  /// In en, this message translates to:
  /// **'Administer Medication'**
  String get administerMedication;

  /// No description provided for @uploadDiagnosticMedia.
  ///
  /// In en, this message translates to:
  /// **'Upload Diagnostic Media'**
  String get uploadDiagnosticMedia;

  /// No description provided for @noSoapNotesRecorded.
  ///
  /// In en, this message translates to:
  /// **'No SOAP notes recorded for this visit yet.'**
  String get noSoapNotesRecorded;

  /// No description provided for @noMedicationsAdministered.
  ///
  /// In en, this message translates to:
  /// **'No medications administered yet.'**
  String get noMedicationsAdministered;

  /// No description provided for @noMediaAttached.
  ///
  /// In en, this message translates to:
  /// **'No diagnostic images attached yet.'**
  String get noMediaAttached;

  /// No description provided for @signVisitNotice.
  ///
  /// In en, this message translates to:
  /// **'Once signed and locked, clinical exam findings cannot be altered.'**
  String get signVisitNotice;

  /// No description provided for @signInToClinic.
  ///
  /// In en, this message translates to:
  /// **'Sign In to Your Clinic'**
  String get signInToClinic;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @clinicalSecurityNotice.
  ///
  /// In en, this message translates to:
  /// **'Secured enterprise veterinary system. All clinical entries are cryptographically stamped.'**
  String get clinicalSecurityNotice;

  /// No description provided for @staffDirectory.
  ///
  /// In en, this message translates to:
  /// **'Staff Directory'**
  String get staffDirectory;

  /// No description provided for @addStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Add Staff Member'**
  String get addStaffMember;

  /// No description provided for @roleDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor / Veterinarian'**
  String get roleDoctor;

  /// No description provided for @roleTechnician.
  ///
  /// In en, this message translates to:
  /// **'Veterinary Technician'**
  String get roleTechnician;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Clinic Administrator'**
  String get roleAdmin;

  /// No description provided for @roleReceptionist.
  ///
  /// In en, this message translates to:
  /// **'Receptionist'**
  String get roleReceptionist;

  /// No description provided for @manageClinicStaff.
  ///
  /// In en, this message translates to:
  /// **'Manage Clinic Staff'**
  String get manageClinicStaff;

  /// No description provided for @practitionerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Practitioner profile not found'**
  String get practitionerNotFound;

  /// No description provided for @practitionerNotFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'The requested staff credentials could not be loaded.'**
  String get practitionerNotFoundDesc;

  /// No description provided for @activeStaff.
  ///
  /// In en, this message translates to:
  /// **'Active Staff'**
  String get activeStaff;

  /// No description provided for @suspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get suspended;

  /// No description provided for @clinicalPractice.
  ///
  /// In en, this message translates to:
  /// **'Clinical Practice'**
  String get clinicalPractice;

  /// No description provided for @assignedPractice.
  ///
  /// In en, this message translates to:
  /// **'Assigned Practice'**
  String get assignedPractice;

  /// No description provided for @switchClinicalPractice.
  ///
  /// In en, this message translates to:
  /// **'Switch Clinical Practice'**
  String get switchClinicalPractice;

  /// No description provided for @onDutyAvailability.
  ///
  /// In en, this message translates to:
  /// **'On-Duty Availability'**
  String get onDutyAvailability;

  /// No description provided for @availableForTriage.
  ///
  /// In en, this message translates to:
  /// **'Available for consultations & triage'**
  String get availableForTriage;

  /// No description provided for @unavailableForTriage.
  ///
  /// In en, this message translates to:
  /// **'Off-duty / Not accepting new cases'**
  String get unavailableForTriage;

  /// No description provided for @clinicalWorkload.
  ///
  /// In en, this message translates to:
  /// **'Clinical Workload'**
  String get clinicalWorkload;

  /// No description provided for @activeCasesCount.
  ///
  /// In en, this message translates to:
  /// **'Active Cases'**
  String get activeCasesCount;

  /// No description provided for @deaWitness.
  ///
  /// In en, this message translates to:
  /// **'DEA Witness'**
  String get deaWitness;

  /// No description provided for @authorized.
  ///
  /// In en, this message translates to:
  /// **'Authorized'**
  String get authorized;

  /// No description provided for @notApplicable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notApplicable;

  /// No description provided for @credentialsAndLicensure.
  ///
  /// In en, this message translates to:
  /// **'Credentials & Licensure'**
  String get credentialsAndLicensure;

  /// No description provided for @licenseNumber.
  ///
  /// In en, this message translates to:
  /// **'License Number'**
  String get licenseNumber;

  /// No description provided for @notOnFile.
  ///
  /// In en, this message translates to:
  /// **'Not on file'**
  String get notOnFile;

  /// No description provided for @deaRegistration.
  ///
  /// In en, this message translates to:
  /// **'DEA Registration'**
  String get deaRegistration;

  /// No description provided for @clinicEmail.
  ///
  /// In en, this message translates to:
  /// **'Clinic Email'**
  String get clinicEmail;

  /// No description provided for @directPhone.
  ///
  /// In en, this message translates to:
  /// **'Direct Phone'**
  String get directPhone;

  /// No description provided for @biographyAndExperience.
  ///
  /// In en, this message translates to:
  /// **'Biography & Experience'**
  String get biographyAndExperience;

  /// No description provided for @clinicalAuthorizations.
  ///
  /// In en, this message translates to:
  /// **'Clinical Authorizations'**
  String get clinicalAuthorizations;

  /// No description provided for @prescribeRx.
  ///
  /// In en, this message translates to:
  /// **'Prescribe Rx'**
  String get prescribeRx;

  /// No description provided for @controlledSubstances.
  ///
  /// In en, this message translates to:
  /// **'Controlled Substances'**
  String get controlledSubstances;

  /// No description provided for @surgeryClearance.
  ///
  /// In en, this message translates to:
  /// **'Surgery Clearance'**
  String get surgeryClearance;

  /// No description provided for @staffManagement.
  ///
  /// In en, this message translates to:
  /// **'Staff Management'**
  String get staffManagement;

  /// No description provided for @billingAndInvoicing.
  ///
  /// In en, this message translates to:
  /// **'Billing & Invoicing'**
  String get billingAndInvoicing;

  /// No description provided for @ownerDashboard.
  ///
  /// In en, this message translates to:
  /// **'Owner Dashboard'**
  String get ownerDashboard;

  /// No description provided for @legalAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Legal & Account Privacy'**
  String get legalAndPrivacy;

  /// No description provided for @medicalAndLegalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Medical & Legal Disclaimer'**
  String get medicalAndLegalDisclaimer;

  /// No description provided for @medicalDisclaimerNotice.
  ///
  /// In en, this message translates to:
  /// **'Guideline 1.4.1 & Veterinary Regulatory Notice'**
  String get medicalDisclaimerNotice;

  /// No description provided for @deletePractitionerAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Practitioner Account'**
  String get deletePractitionerAccount;

  /// No description provided for @deleteAccountNotice.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove login credentials and data'**
  String get deleteAccountNotice;

  /// No description provided for @manageClinicStaffDirectory.
  ///
  /// In en, this message translates to:
  /// **'Manage Clinic Staff Directory'**
  String get manageClinicStaffDirectory;

  /// No description provided for @clinicStaffDirectory.
  ///
  /// In en, this message translates to:
  /// **'Clinic Staff Directory'**
  String get clinicStaffDirectory;

  /// No description provided for @searchStaffHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, role, email, or specialty...'**
  String get searchStaffHint;

  /// No description provided for @allRoles.
  ///
  /// In en, this message translates to:
  /// **'All Roles'**
  String get allRoles;

  /// No description provided for @allStaff.
  ///
  /// In en, this message translates to:
  /// **'All Staff'**
  String get allStaff;

  /// No description provided for @roleVeterinarian.
  ///
  /// In en, this message translates to:
  /// **'Veterinarians'**
  String get roleVeterinarian;

  /// No description provided for @headVets.
  ///
  /// In en, this message translates to:
  /// **'Head Vets'**
  String get headVets;

  /// No description provided for @fieldVets.
  ///
  /// In en, this message translates to:
  /// **'Field Vets'**
  String get fieldVets;

  /// No description provided for @vetTechs.
  ///
  /// In en, this message translates to:
  /// **'Vet Techs'**
  String get vetTechs;

  /// No description provided for @assistants.
  ///
  /// In en, this message translates to:
  /// **'Assistants'**
  String get assistants;

  /// No description provided for @receptionists.
  ///
  /// In en, this message translates to:
  /// **'Receptionists'**
  String get receptionists;

  /// No description provided for @roleTech.
  ///
  /// In en, this message translates to:
  /// **'Tech'**
  String get roleTech;

  /// No description provided for @roleReceptionistShort.
  ///
  /// In en, this message translates to:
  /// **'Receptionist'**
  String get roleReceptionistShort;

  /// No description provided for @roleAdminShort.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdminShort;

  /// No description provided for @roleIntern.
  ///
  /// In en, this message translates to:
  /// **'Intern'**
  String get roleIntern;

  /// No description provided for @noStaffFound.
  ///
  /// In en, this message translates to:
  /// **'No staff members found'**
  String get noStaffFound;

  /// No description provided for @registerNewStaff.
  ///
  /// In en, this message translates to:
  /// **'Register New Staff Member'**
  String get registerNewStaff;

  /// No description provided for @editStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Edit Staff Member'**
  String get editStaffMember;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @witnessPin.
  ///
  /// In en, this message translates to:
  /// **'Witness PIN (4-Digits)'**
  String get witnessPin;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get jobTitle;

  /// No description provided for @specialty.
  ///
  /// In en, this message translates to:
  /// **'Specialty'**
  String get specialty;

  /// No description provided for @saveStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Save Staff Member'**
  String get saveStaffMember;

  /// No description provided for @registerStaff.
  ///
  /// In en, this message translates to:
  /// **'Register Staff'**
  String get registerStaff;

  /// No description provided for @deleteStaffConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this staff member?'**
  String get deleteStaffConfirm;

  /// No description provided for @triageSeverityLevel.
  ///
  /// In en, this message translates to:
  /// **'Triage Severity Level'**
  String get triageSeverityLevel;

  /// No description provided for @encounterStatus.
  ///
  /// In en, this message translates to:
  /// **'Encounter Status'**
  String get encounterStatus;

  /// No description provided for @openStatus.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openStatus;

  /// No description provided for @inProgressStatus.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgressStatus;

  /// No description provided for @underObservationStatus.
  ///
  /// In en, this message translates to:
  /// **'Under Observation'**
  String get underObservationStatus;

  /// No description provided for @closedStatus.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closedStatus;

  /// No description provided for @clinicalVisitsAndEncounters.
  ///
  /// In en, this message translates to:
  /// **'Clinical Visits & Encounters'**
  String get clinicalVisitsAndEncounters;

  /// No description provided for @noVisitsRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No Visits Recorded Yet'**
  String get noVisitsRecordedYet;

  /// No description provided for @noVisitsRecordedDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap below to open the first clinical visit encounter for recording SOAP examination findings, diagnostic images, medication doses, and addenda.'**
  String get noVisitsRecordedDesc;

  /// No description provided for @openInitialConsultation.
  ///
  /// In en, this message translates to:
  /// **'Open Initial Consultation Visit'**
  String get openInitialConsultation;

  /// No description provided for @editChiefComplaint.
  ///
  /// In en, this message translates to:
  /// **'Edit Chief Complaint'**
  String get editChiefComplaint;

  /// No description provided for @enterChiefComplaintHint.
  ///
  /// In en, this message translates to:
  /// **'Enter chief complaint...'**
  String get enterChiefComplaintHint;

  /// No description provided for @diagnosesAndHypotheses.
  ///
  /// In en, this message translates to:
  /// **'Diagnoses & Hypotheses'**
  String get diagnosesAndHypotheses;

  /// No description provided for @updateDiagnoses.
  ///
  /// In en, this message translates to:
  /// **'Update Diagnoses'**
  String get updateDiagnoses;

  /// No description provided for @noneEstablishedYet.
  ///
  /// In en, this message translates to:
  /// **'None established yet'**
  String get noneEstablishedYet;

  /// No description provided for @pendingInvestigation.
  ///
  /// In en, this message translates to:
  /// **'Pending investigation/response'**
  String get pendingInvestigation;

  /// No description provided for @editVisit.
  ///
  /// In en, this message translates to:
  /// **'Edit Visit'**
  String get editVisit;

  /// No description provided for @editVisitDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Visit Details'**
  String get editVisitDetails;

  /// No description provided for @visitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit Title'**
  String get visitTitle;

  /// No description provided for @visitType.
  ///
  /// In en, this message translates to:
  /// **'Visit Type'**
  String get visitType;

  /// No description provided for @consultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get consultation;

  /// No description provided for @followUp.
  ///
  /// In en, this message translates to:
  /// **'Follow-up'**
  String get followUp;

  /// No description provided for @emergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get emergency;

  /// No description provided for @surgeryRecheck.
  ///
  /// In en, this message translates to:
  /// **'Surgery Re-check'**
  String get surgeryRecheck;

  /// No description provided for @routineCheckup.
  ///
  /// In en, this message translates to:
  /// **'Routine Checkup'**
  String get routineCheckup;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'LOCKED'**
  String get locked;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @activeBadge.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get activeBadge;

  /// No description provided for @encounterDate.
  ///
  /// In en, this message translates to:
  /// **'Encounter Date'**
  String get encounterDate;

  /// No description provided for @attendingClinician.
  ///
  /// In en, this message translates to:
  /// **'Attending'**
  String get attendingClinician;

  /// No description provided for @signedAndFinalized.
  ///
  /// In en, this message translates to:
  /// **'Signed & Finalized'**
  String get signedAndFinalized;

  /// No description provided for @editSoapExam.
  ///
  /// In en, this message translates to:
  /// **'Edit SOAP Exam'**
  String get editSoapExam;

  /// No description provided for @administerDose.
  ///
  /// In en, this message translates to:
  /// **'Administer Dose'**
  String get administerDose;

  /// No description provided for @signAndLockVisit.
  ///
  /// In en, this message translates to:
  /// **'Sign & Lock Visit Record'**
  String get signAndLockVisit;

  /// No description provided for @soapPhysicalExam.
  ///
  /// In en, this message translates to:
  /// **'SOAP Physical Examination'**
  String get soapPhysicalExam;

  /// No description provided for @noSoapExamRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No SOAP Exam Recorded Yet'**
  String get noSoapExamRecordedYet;

  /// No description provided for @noSoapExamDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Record SOAP Exam\" above to document vitals, subjective observations, assessment, and treatment plan.'**
  String get noSoapExamDesc;

  /// No description provided for @immutableAddenda.
  ///
  /// In en, this message translates to:
  /// **'Immutable Addenda'**
  String get immutableAddenda;

  /// No description provided for @noAddendaSigned.
  ///
  /// In en, this message translates to:
  /// **'No addendums appended to this signed record.'**
  String get noAddendaSigned;

  /// No description provided for @addendaCanBeAppendedOnceSigned.
  ///
  /// In en, this message translates to:
  /// **'Addendums can be appended once the encounter is signed.'**
  String get addendaCanBeAppendedOnceSigned;

  /// No description provided for @startNewVisitEncounter.
  ///
  /// In en, this message translates to:
  /// **'Start New Visit Encounter'**
  String get startNewVisitEncounter;

  /// No description provided for @encounterType.
  ///
  /// In en, this message translates to:
  /// **'Encounter Type'**
  String get encounterType;

  /// No description provided for @visitTitleOrPurpose.
  ///
  /// In en, this message translates to:
  /// **'Visit Title / Purpose'**
  String get visitTitleOrPurpose;

  /// No description provided for @beginVisitEncounter.
  ///
  /// In en, this message translates to:
  /// **'Begin Visit Encounter'**
  String get beginVisitEncounter;

  /// No description provided for @pleaseEnterVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a visit title'**
  String get pleaseEnterVisitTitle;

  /// No description provided for @pleaseEnterVetName.
  ///
  /// In en, this message translates to:
  /// **'Please enter attending clinician name'**
  String get pleaseEnterVetName;

  /// No description provided for @saveAndSignSoapNote.
  ///
  /// In en, this message translates to:
  /// **'Save & Sign SOAP Note'**
  String get saveAndSignSoapNote;

  /// No description provided for @prescribeMedication.
  ///
  /// In en, this message translates to:
  /// **'Prescribe Medication / Treatment'**
  String get prescribeMedication;

  /// No description provided for @selectMedicine.
  ///
  /// In en, this message translates to:
  /// **'Select Medicine'**
  String get selectMedicine;

  /// No description provided for @additionalClinicalOrders.
  ///
  /// In en, this message translates to:
  /// **'Additional Clinical Orders & Instructions'**
  String get additionalClinicalOrders;

  /// No description provided for @appendClinicalAddendum.
  ///
  /// In en, this message translates to:
  /// **'Append Clinical Addendum'**
  String get appendClinicalAddendum;

  /// No description provided for @immutableMedicalRecord.
  ///
  /// In en, this message translates to:
  /// **'IMMUTABLE MEDICAL RECORD'**
  String get immutableMedicalRecord;

  /// No description provided for @addendaNotice.
  ///
  /// In en, this message translates to:
  /// **'Addenda are append-only. Once signed and committed, this entry cannot be altered or deleted.'**
  String get addendaNotice;

  /// No description provided for @signingVeterinarian.
  ///
  /// In en, this message translates to:
  /// **'Signing Veterinarian'**
  String get signingVeterinarian;

  /// No description provided for @addendumObservations.
  ///
  /// In en, this message translates to:
  /// **'Addendum Clinical Observations & Notes'**
  String get addendumObservations;

  /// No description provided for @certifyAddendum.
  ///
  /// In en, this message translates to:
  /// **'I certify that this addendum is medically accurate and represents legal clinical documentation.'**
  String get certifyAddendum;

  /// No description provided for @signAndCommitAddendum.
  ///
  /// In en, this message translates to:
  /// **'Sign & Commit Addendum'**
  String get signAndCommitAddendum;

  /// No description provided for @administerMedicationImmediate.
  ///
  /// In en, this message translates to:
  /// **'Administer Medication'**
  String get administerMedicationImmediate;

  /// No description provided for @immediateDoseAndStock.
  ///
  /// In en, this message translates to:
  /// **'Case Encounter • Immediate Dose & Stock Deduction'**
  String get immediateDoseAndStock;

  /// No description provided for @dosageQuantity.
  ///
  /// In en, this message translates to:
  /// **'Dosage Quantity'**
  String get dosageQuantity;

  /// No description provided for @routeOfAdministration.
  ///
  /// In en, this message translates to:
  /// **'Route of Administration'**
  String get routeOfAdministration;

  /// No description provided for @controlledSubstanceWitnessNotice.
  ///
  /// In en, this message translates to:
  /// **'Controlled Substance: DEA witness PIN confirmation will be required.'**
  String get controlledSubstanceWitnessNotice;

  /// No description provided for @confirmAndAdministerDose.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Administer Dose'**
  String get confirmAndAdministerDose;

  /// No description provided for @professionalVeterinaryOnly.
  ///
  /// In en, this message translates to:
  /// **'Professional Veterinary Use Only'**
  String get professionalVeterinaryOnly;

  /// No description provided for @professionalVeterinaryDesc.
  ///
  /// In en, this message translates to:
  /// **'VetManager Mobile is designed strictly for licensed veterinarians, credentialed veterinary technicians, and authorized clinical staff. It is an enterprise practice management and medical charting platform and is NOT intended for animal owner self-diagnosis or non-professional clinical administration.'**
  String get professionalVeterinaryDesc;

  /// No description provided for @auxiliaryDecisionSupport.
  ///
  /// In en, this message translates to:
  /// **'Auxiliary Decision Support & Independent Judgment'**
  String get auxiliaryDecisionSupport;

  /// No description provided for @auxiliaryDecisionDesc.
  ///
  /// In en, this message translates to:
  /// **'All calculators, triage priority indicators, radiograph viewer filters, and clinical templates provided within this application are auxiliary decision-support tools. They DO NOT replace, supersede, or override independent professional veterinary clinical judgment, comprehensive physical examination, or diagnostic laboratory testing.'**
  String get auxiliaryDecisionDesc;

  /// No description provided for @dosageResponsibility.
  ///
  /// In en, this message translates to:
  /// **'Dosage Calculation & Pharmacological Responsibility'**
  String get dosageResponsibility;

  /// No description provided for @dosageResponsibilityDesc.
  ///
  /// In en, this message translates to:
  /// **'Before administering any medication, anesthetic agent, fluid therapy, or controlled substance, the attending licensed veterinarian is solely responsible for verifying the patient weight, drug concentration, dosage rate, and potential contraindications. Never rely solely on software calculations for patient therapy.'**
  String get dosageResponsibilityDesc;

  /// No description provided for @emergenciesNotice.
  ///
  /// In en, this message translates to:
  /// **'Acute & Life-Threatening Emergencies'**
  String get emergenciesNotice;

  /// No description provided for @emergenciesDesc.
  ///
  /// In en, this message translates to:
  /// **'In life-threatening situations, patient stabilization, immediate physical resuscitation, airway maintenance, and critical care protocols take precedence over digital documentation. Complete electronic charting only once the patient is hemodynamically stable.'**
  String get emergenciesDesc;

  /// No description provided for @recordRetentionCompliance.
  ///
  /// In en, this message translates to:
  /// **'Statutory Record Retention & Compliance'**
  String get recordRetentionCompliance;

  /// No description provided for @recordRetentionDesc.
  ///
  /// In en, this message translates to:
  /// **'Clinical progress notes, medical addenda, surgical consents, and pharmacy movement ledgers recorded in VetManager are immutable and append-only to satisfy regional veterinary statutory retention mandates and regulatory board compliance standards.'**
  String get recordRetentionDesc;

  /// No description provided for @iAcknowledgeAndUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I Acknowledge & Understand'**
  String get iAcknowledgeAndUnderstand;

  /// No description provided for @confirmDeletion.
  ///
  /// In en, this message translates to:
  /// **'Confirm Deletion'**
  String get confirmDeletion;

  /// No description provided for @confirmDeletionMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you absolutely sure you want to permanently delete your practitioner account? All active sessions will be terminated immediately.'**
  String get confirmDeletionMessage;

  /// No description provided for @permanentlyDelete.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete'**
  String get permanentlyDelete;

  /// No description provided for @accountDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your practitioner account has been deleted successfully.'**
  String get accountDeletedSuccess;

  /// No description provided for @deleteAccountWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Irreversible Action'**
  String get deleteAccountWarningTitle;

  /// No description provided for @deleteAccountWarningDesc.
  ///
  /// In en, this message translates to:
  /// **'Deleting your practitioner account will permanently revoke your access, invalidate all active sessions, and remove your credentials. Clinical medical records you authored will remain archived according to statutory compliance requirements.'**
  String get deleteAccountWarningDesc;

  /// No description provided for @deleteAccountCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I understand that this action is permanent and cannot be undone.'**
  String get deleteAccountCheckbox;

  /// No description provided for @deleteAccountPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password to authorize deletion:'**
  String get deleteAccountPasswordPrompt;

  /// No description provided for @camel.
  ///
  /// In en, this message translates to:
  /// **'Camel'**
  String get camel;

  /// No description provided for @addSpecies.
  ///
  /// In en, this message translates to:
  /// **'Add Species'**
  String get addSpecies;

  /// No description provided for @newSpecies.
  ///
  /// In en, this message translates to:
  /// **'New Species'**
  String get newSpecies;

  /// No description provided for @enterSpeciesName.
  ///
  /// In en, this message translates to:
  /// **'Enter Species Name'**
  String get enterSpeciesName;

  /// No description provided for @speciesNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Camel, Falcon, Rabbit...'**
  String get speciesNameHint;

  /// No description provided for @speciesAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Species added successfully'**
  String get speciesAddedSuccessfully;

  /// No description provided for @exportVisitPdf.
  ///
  /// In en, this message translates to:
  /// **'Export Visit PDF'**
  String get exportVisitPdf;

  /// No description provided for @exportCasePdf.
  ///
  /// In en, this message translates to:
  /// **'Export Case Dossier PDF'**
  String get exportCasePdf;

  /// No description provided for @generatingPdf.
  ///
  /// In en, this message translates to:
  /// **'Generating PDF...'**
  String get generatingPdf;

  /// No description provided for @pdfExportNoConnection.
  ///
  /// In en, this message translates to:
  /// **'Network connection required to generate PDF report'**
  String get pdfExportNoConnection;

  /// No description provided for @pdfExportNotSynced.
  ///
  /// In en, this message translates to:
  /// **'Please sync this record before exporting PDF'**
  String get pdfExportNotSynced;

  /// No description provided for @pdfExportFailedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Unable to generate PDF report. Please try again.'**
  String get pdfExportFailedGeneric;

  /// No description provided for @pdfExportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'PDF export is currently unavailable'**
  String get pdfExportUnavailable;

  /// No description provided for @selectInventoryMedication.
  ///
  /// In en, this message translates to:
  /// **'Please select a medication from clinic inventory'**
  String get selectInventoryMedication;

  /// No description provided for @searchInventoryMedicationHint.
  ///
  /// In en, this message translates to:
  /// **'Search clinic inventory by name or SKU...'**
  String get searchInventoryMedicationHint;

  /// No description provided for @noInventoryProductsSynced.
  ///
  /// In en, this message translates to:
  /// **'No inventory products synced yet. Sync with the server or add products on the web portal.'**
  String get noInventoryProductsSynced;

  /// No description provided for @stockAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock: {qty} {unit}'**
  String stockAvailableLabel(String qty, String unit);

  /// No description provided for @attendingVeterinarian.
  ///
  /// In en, this message translates to:
  /// **'Attending Veterinarian'**
  String get attendingVeterinarian;

  /// No description provided for @assignAttendingDoctor.
  ///
  /// In en, this message translates to:
  /// **'Assign attending doctor...'**
  String get assignAttendingDoctor;

  /// No description provided for @searchDoctorHint.
  ///
  /// In en, this message translates to:
  /// **'Search doctor by name or role...'**
  String get searchDoctorHint;

  /// No description provided for @autoAssignToMe.
  ///
  /// In en, this message translates to:
  /// **'Auto-assign to me'**
  String get autoAssignToMe;

  /// No description provided for @noMatchingDoctors.
  ///
  /// In en, this message translates to:
  /// **'No matching doctors found.'**
  String get noMatchingDoctors;

  /// No description provided for @reassignDoctor.
  ///
  /// In en, this message translates to:
  /// **'Reassign Doctor'**
  String get reassignDoctor;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Case assignments, stock alerts, and sync updates will appear here.'**
  String get noNotificationsSubtitle;

  /// No description provided for @lowStockAlertThreshold.
  ///
  /// In en, this message translates to:
  /// **'Low Stock Alert Threshold'**
  String get lowStockAlertThreshold;

  /// No description provided for @lowStockThresholdHint.
  ///
  /// In en, this message translates to:
  /// **'Minimum base units (ml, g, piece) before alert. Set to 0 to disable.'**
  String get lowStockThresholdHint;

  /// No description provided for @lowStockDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get lowStockDisabled;

  /// No description provided for @lowStockThresholdUpdated.
  ///
  /// In en, this message translates to:
  /// **'Low-stock alert threshold updated'**
  String get lowStockThresholdUpdated;

  /// No description provided for @lowStockThresholdInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number (0 or greater)'**
  String get lowStockThresholdInvalid;

  /// No description provided for @viewAction.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewAction;

  /// No description provided for @syncRejectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Sync Rejection Details'**
  String get syncRejectionDetails;

  /// No description provided for @inventoryAlertDetails.
  ///
  /// In en, this message translates to:
  /// **'Inventory Alert Details'**
  String get inventoryAlertDetails;

  /// No description provided for @batchExpiryDetails.
  ///
  /// In en, this message translates to:
  /// **'Batch Expiry Details'**
  String get batchExpiryDetails;

  /// No description provided for @remainingStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining Stock'**
  String get remainingStockLabel;

  /// No description provided for @thresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Alert Threshold'**
  String get thresholdLabel;

  /// No description provided for @batchNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch Number'**
  String get batchNumberLabel;

  /// No description provided for @expirationDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiration Date'**
  String get expirationDateLabel;

  /// No description provided for @reasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reasonLabel;

  /// No description provided for @targetRecordLabel.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get targetRecordLabel;

  /// No description provided for @fullCaseFlowsheet.
  ///
  /// In en, this message translates to:
  /// **'Full Case Flowsheet'**
  String get fullCaseFlowsheet;

  /// No description provided for @shareOrDownloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Share / Download PDF'**
  String get shareOrDownloadPdf;

  /// No description provided for @vitalsFlowsheet.
  ///
  /// In en, this message translates to:
  /// **'Vitals Flowsheet'**
  String get vitalsFlowsheet;

  /// No description provided for @medicationsAndDosesLog.
  ///
  /// In en, this message translates to:
  /// **'Medications & Doses Log'**
  String get medicationsAndDosesLog;

  /// No description provided for @visualProgressGallery.
  ///
  /// In en, this message translates to:
  /// **'Visual Progress Gallery'**
  String get visualProgressGallery;

  /// No description provided for @chronologicalVisitsTimeline.
  ///
  /// In en, this message translates to:
  /// **'Chronological Visits Timeline'**
  String get chronologicalVisitsTimeline;

  /// No description provided for @vitalMetricLabel.
  ///
  /// In en, this message translates to:
  /// **'Vital Metric'**
  String get vitalMetricLabel;

  /// No description provided for @temperatureCelsiusLabel.
  ///
  /// In en, this message translates to:
  /// **'Temperature (°C)'**
  String get temperatureCelsiusLabel;

  /// No description provided for @heartRateBpmLabel.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate (bpm)'**
  String get heartRateBpmLabel;

  /// No description provided for @respiratoryRateBpmLabel.
  ///
  /// In en, this message translates to:
  /// **'Respiratory Rate (rpm)'**
  String get respiratoryRateBpmLabel;

  /// No description provided for @bodyConditionScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'BCS'**
  String get bodyConditionScoreLabel;

  /// No description provided for @painScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Pain Score'**
  String get painScoreLabel;

  /// No description provided for @noVitalsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No visits or vitals recorded for this case yet.'**
  String get noVitalsRecorded;

  /// No description provided for @noMedicationsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No medications administered for this case yet.'**
  String get noMedicationsRecorded;

  /// No description provided for @noMediaRecorded.
  ///
  /// In en, this message translates to:
  /// **'No diagnostic images recorded for this case yet.'**
  String get noMediaRecorded;

  /// No description provided for @noVisitsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No visits recorded for this case yet.'**
  String get noVisitsRecorded;

  /// No description provided for @signedLabel.
  ///
  /// In en, this message translates to:
  /// **'Signed'**
  String get signedLabel;

  /// No description provided for @offlineModeBadge.
  ///
  /// In en, this message translates to:
  /// **'Offline Ready'**
  String get offlineModeBadge;

  /// No description provided for @generalCaseCheck.
  ///
  /// In en, this message translates to:
  /// **'General Case Check'**
  String get generalCaseCheck;

  /// No description provided for @visitTypeOutpatient.
  ///
  /// In en, this message translates to:
  /// **'Outpatient'**
  String get visitTypeOutpatient;

  /// No description provided for @visitTypeInpatient.
  ///
  /// In en, this message translates to:
  /// **'Inpatient'**
  String get visitTypeInpatient;

  /// No description provided for @visitTypeFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Follow Up'**
  String get visitTypeFollowUp;

  /// No description provided for @visitTypeConsultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get visitTypeConsultation;

  /// No description provided for @visitTypeEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get visitTypeEmergency;

  /// No description provided for @visitTypeSurgery.
  ///
  /// In en, this message translates to:
  /// **'Surgery'**
  String get visitTypeSurgery;

  /// No description provided for @visitTypeFieldFarm.
  ///
  /// In en, this message translates to:
  /// **'Field Farm Visit'**
  String get visitTypeFieldFarm;

  /// No description provided for @careSettingInpatient.
  ///
  /// In en, this message translates to:
  /// **'Inpatient'**
  String get careSettingInpatient;

  /// No description provided for @careSettingOutpatient.
  ///
  /// In en, this message translates to:
  /// **'Outpatient'**
  String get careSettingOutpatient;

  /// No description provided for @careSettingFieldFarm.
  ///
  /// In en, this message translates to:
  /// **'Field / Farm'**
  String get careSettingFieldFarm;

  /// No description provided for @crtSecondsLabel.
  ///
  /// In en, this message translates to:
  /// **'CRT (sec)'**
  String get crtSecondsLabel;

  /// No description provided for @mucousMembraneLabel.
  ///
  /// In en, this message translates to:
  /// **'Mucous Membrane'**
  String get mucousMembraneLabel;

  /// No description provided for @generalAttitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'General Attitude'**
  String get generalAttitudeLabel;

  /// No description provided for @appetiteLabel.
  ///
  /// In en, this message translates to:
  /// **'Appetite'**
  String get appetiteLabel;

  /// No description provided for @equineSpecializedExam.
  ///
  /// In en, this message translates to:
  /// **'Equine Specialized Exam (GI, Resp & Lameness)'**
  String get equineSpecializedExam;

  /// No description provided for @respiratoryCheckLabel.
  ///
  /// In en, this message translates to:
  /// **'Respiratory Check'**
  String get respiratoryCheckLabel;

  /// No description provided for @gutSoundsLabel.
  ///
  /// In en, this message translates to:
  /// **'Gut Sounds'**
  String get gutSoundsLabel;

  /// No description provided for @digestiveDisorderLabel.
  ///
  /// In en, this message translates to:
  /// **'Digestive Disorder'**
  String get digestiveDisorderLabel;

  /// No description provided for @gutCommentLabel.
  ///
  /// In en, this message translates to:
  /// **'Gut Comment'**
  String get gutCommentLabel;

  /// No description provided for @movementLabel.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get movementLabel;

  /// No description provided for @degreeOfLamenessLabel.
  ///
  /// In en, this message translates to:
  /// **'Degree of Lameness (AAEP)'**
  String get degreeOfLamenessLabel;

  /// No description provided for @lameOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Lame On'**
  String get lameOnLabel;

  /// No description provided for @digitalPulseLabel.
  ///
  /// In en, this message translates to:
  /// **'Digital Pulse'**
  String get digitalPulseLabel;

  /// No description provided for @lamenessCommentLabel.
  ///
  /// In en, this message translates to:
  /// **'Lameness Comment'**
  String get lamenessCommentLabel;

  /// No description provided for @historySubjectiveLabel.
  ///
  /// In en, this message translates to:
  /// **'History (Subjective)'**
  String get historySubjectiveLabel;

  /// No description provided for @notesObjectiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (Objective)'**
  String get notesObjectiveLabel;

  /// No description provided for @diagnosisAssessmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis (Assessment)'**
  String get diagnosisAssessmentLabel;

  /// No description provided for @treatmentPlanLabel.
  ///
  /// In en, this message translates to:
  /// **'Treatment Plan'**
  String get treatmentPlanLabel;

  /// No description provided for @examPinkMoist.
  ///
  /// In en, this message translates to:
  /// **'Pink & Moist'**
  String get examPinkMoist;

  /// No description provided for @examPale.
  ///
  /// In en, this message translates to:
  /// **'Pale'**
  String get examPale;

  /// No description provided for @examCongested.
  ///
  /// In en, this message translates to:
  /// **'Congested / Red'**
  String get examCongested;

  /// No description provided for @examToxicLine.
  ///
  /// In en, this message translates to:
  /// **'Toxic Line'**
  String get examToxicLine;

  /// No description provided for @examIcteric.
  ///
  /// In en, this message translates to:
  /// **'Icteric'**
  String get examIcteric;

  /// No description provided for @examCyanotic.
  ///
  /// In en, this message translates to:
  /// **'Cyanotic'**
  String get examCyanotic;

  /// No description provided for @examBar.
  ///
  /// In en, this message translates to:
  /// **'BAR (Bright & Alert)'**
  String get examBar;

  /// No description provided for @examQar.
  ///
  /// In en, this message translates to:
  /// **'QAR (Quiet)'**
  String get examQar;

  /// No description provided for @examDepressed.
  ///
  /// In en, this message translates to:
  /// **'Depressed'**
  String get examDepressed;

  /// No description provided for @examObtunded.
  ///
  /// In en, this message translates to:
  /// **'Obtunded'**
  String get examObtunded;

  /// No description provided for @examAnxious.
  ///
  /// In en, this message translates to:
  /// **'Anxious / Colicky'**
  String get examAnxious;

  /// No description provided for @examNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get examNormal;

  /// No description provided for @examReduced.
  ///
  /// In en, this message translates to:
  /// **'Reduced'**
  String get examReduced;

  /// No description provided for @examAnorexic.
  ///
  /// In en, this message translates to:
  /// **'Anorexic / Off Feed'**
  String get examAnorexic;

  /// No description provided for @reproductive.
  ///
  /// In en, this message translates to:
  /// **'Reproductive'**
  String get reproductive;

  /// No description provided for @reproductiveCases.
  ///
  /// In en, this message translates to:
  /// **'Reproductive Cases'**
  String get reproductiveCases;

  /// No description provided for @newReproductiveCase.
  ///
  /// In en, this message translates to:
  /// **'New Reproductive Case'**
  String get newReproductiveCase;

  /// No description provided for @editReproductiveCase.
  ///
  /// In en, this message translates to:
  /// **'Edit Reproductive Case'**
  String get editReproductiveCase;

  /// No description provided for @reproductiveVisit.
  ///
  /// In en, this message translates to:
  /// **'Reproductive Visit'**
  String get reproductiveVisit;

  /// No description provided for @firstVisitMain.
  ///
  /// In en, this message translates to:
  /// **'1st Visit (Main)'**
  String get firstVisitMain;

  /// No description provided for @addVisit.
  ///
  /// In en, this message translates to:
  /// **'Add Visit'**
  String get addVisit;

  /// No description provided for @reproCycleType.
  ///
  /// In en, this message translates to:
  /// **'Cycle Type'**
  String get reproCycleType;

  /// No description provided for @reproCycleBreedingTracking.
  ///
  /// In en, this message translates to:
  /// **'Breeding & Follicle Tracking'**
  String get reproCycleBreedingTracking;

  /// No description provided for @reproCyclePregnancyCheck.
  ///
  /// In en, this message translates to:
  /// **'Pregnancy Check'**
  String get reproCyclePregnancyCheck;

  /// No description provided for @reproCyclePostpartumInfertility.
  ///
  /// In en, this message translates to:
  /// **'Postpartum / Infertility'**
  String get reproCyclePostpartumInfertility;

  /// No description provided for @reproCycleEmbryoTransfer.
  ///
  /// In en, this message translates to:
  /// **'Embryo Transfer'**
  String get reproCycleEmbryoTransfer;

  /// No description provided for @reproStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get reproStatus;

  /// No description provided for @reproStatusMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get reproStatusMonitoring;

  /// No description provided for @reproStatusInseminated.
  ///
  /// In en, this message translates to:
  /// **'Inseminated'**
  String get reproStatusInseminated;

  /// No description provided for @reproStatusPregnant.
  ///
  /// In en, this message translates to:
  /// **'Pregnant'**
  String get reproStatusPregnant;

  /// No description provided for @reproNonPregnant.
  ///
  /// In en, this message translates to:
  /// **'Non-Pregnant'**
  String get reproNonPregnant;

  /// No description provided for @reproStatusEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty / Open'**
  String get reproStatusEmpty;

  /// No description provided for @reproStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get reproStatusDelivered;

  /// No description provided for @reproStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get reproStatusClosed;

  /// No description provided for @reproStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get reproStatusCancelled;

  /// No description provided for @reproBreedingMethod.
  ///
  /// In en, this message translates to:
  /// **'Breeding Method'**
  String get reproBreedingMethod;

  /// No description provided for @reproMethodNatural.
  ///
  /// In en, this message translates to:
  /// **'Natural'**
  String get reproMethodNatural;

  /// No description provided for @reproMethodFreshAi.
  ///
  /// In en, this message translates to:
  /// **'Fresh AI'**
  String get reproMethodFreshAi;

  /// No description provided for @reproMethodCooledAi.
  ///
  /// In en, this message translates to:
  /// **'Cooled AI'**
  String get reproMethodCooledAi;

  /// No description provided for @reproMethodFrozenAi.
  ///
  /// In en, this message translates to:
  /// **'Frozen AI'**
  String get reproMethodFrozenAi;

  /// No description provided for @reproSireLabel.
  ///
  /// In en, this message translates to:
  /// **'Sire / Stallion'**
  String get reproSireLabel;

  /// No description provided for @reproInseminationDate.
  ///
  /// In en, this message translates to:
  /// **'Insemination Date'**
  String get reproInseminationDate;

  /// No description provided for @reproExpectedDeliveryDate.
  ///
  /// In en, this message translates to:
  /// **'Expected Delivery Date'**
  String get reproExpectedDeliveryDate;

  /// No description provided for @reproRightOvary.
  ///
  /// In en, this message translates to:
  /// **'R. Ovary'**
  String get reproRightOvary;

  /// No description provided for @reproLeftOvary.
  ///
  /// In en, this message translates to:
  /// **'L. Ovary'**
  String get reproLeftOvary;

  /// No description provided for @reproUterineEdema.
  ///
  /// In en, this message translates to:
  /// **'Uterine Edema'**
  String get reproUterineEdema;

  /// No description provided for @reproHyperEdema.
  ///
  /// In en, this message translates to:
  /// **'Hyper-edema'**
  String get reproHyperEdema;

  /// No description provided for @reproCervix.
  ///
  /// In en, this message translates to:
  /// **'Cervix'**
  String get reproCervix;

  /// No description provided for @reproCervixClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get reproCervixClosed;

  /// No description provided for @reproCervixSemiClosed.
  ///
  /// In en, this message translates to:
  /// **'Semi-Closed'**
  String get reproCervixSemiClosed;

  /// No description provided for @reproCervixOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get reproCervixOpen;

  /// No description provided for @reproCervixSemiOpen.
  ///
  /// In en, this message translates to:
  /// **'Semi-open'**
  String get reproCervixSemiOpen;

  /// No description provided for @reproCervixRigid.
  ///
  /// In en, this message translates to:
  /// **'Rigid'**
  String get reproCervixRigid;

  /// No description provided for @reproCervixRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Relaxed'**
  String get reproCervixRelaxed;

  /// No description provided for @reproUterineTone.
  ///
  /// In en, this message translates to:
  /// **'Uterine Tone'**
  String get reproUterineTone;

  /// No description provided for @reproToneFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get reproToneFair;

  /// No description provided for @reproToneGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get reproToneGood;

  /// No description provided for @reproTonePoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get reproTonePoor;

  /// No description provided for @reproUterus.
  ///
  /// In en, this message translates to:
  /// **'Uterus'**
  String get reproUterus;

  /// No description provided for @reproInseminationAdvice.
  ///
  /// In en, this message translates to:
  /// **'Insemination Time Advice'**
  String get reproInseminationAdvice;

  /// No description provided for @reproAdviceAsap.
  ///
  /// In en, this message translates to:
  /// **'As soon as possible'**
  String get reproAdviceAsap;

  /// No description provided for @reproAdviceTonight.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get reproAdviceTonight;

  /// No description provided for @reproAdviceTomorrowMorning.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow morning'**
  String get reproAdviceTomorrowMorning;

  /// No description provided for @reproAdviceTomorrowEvening.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow evening'**
  String get reproAdviceTomorrowEvening;

  /// No description provided for @reproAdviceDayAfterMorning.
  ///
  /// In en, this message translates to:
  /// **'The day after tomorrow (morning)'**
  String get reproAdviceDayAfterMorning;

  /// No description provided for @reproAdviceDayAfterEvening.
  ///
  /// In en, this message translates to:
  /// **'The day after tomorrow (evening)'**
  String get reproAdviceDayAfterEvening;

  /// No description provided for @reproAdvice3DaysLater.
  ///
  /// In en, this message translates to:
  /// **'3 days later'**
  String get reproAdvice3DaysLater;

  /// No description provided for @reproAdvice4DaysLater.
  ///
  /// In en, this message translates to:
  /// **'4 days later'**
  String get reproAdvice4DaysLater;

  /// No description provided for @reproUltrasoundImages.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound Images'**
  String get reproUltrasoundImages;

  /// No description provided for @reproNextVisit.
  ///
  /// In en, this message translates to:
  /// **'Next Visit'**
  String get reproNextVisit;

  /// No description provided for @reproDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get reproDueToday;

  /// No description provided for @reproOverdueRechecks.
  ///
  /// In en, this message translates to:
  /// **'Overdue Rechecks'**
  String get reproOverdueRechecks;

  /// No description provided for @reproActiveMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Active Monitoring'**
  String get reproActiveMonitoring;

  /// No description provided for @reproConfirmedPregnant.
  ///
  /// In en, this message translates to:
  /// **'Confirmed Pregnant'**
  String get reproConfirmedPregnant;

  /// No description provided for @reproCycleProgression.
  ///
  /// In en, this message translates to:
  /// **'Cycle Progression'**
  String get reproCycleProgression;

  /// No description provided for @reproMedicationNotes.
  ///
  /// In en, this message translates to:
  /// **'Medication Notes'**
  String get reproMedicationNotes;

  /// No description provided for @reproSignAndLock.
  ///
  /// In en, this message translates to:
  /// **'Sign & Lock'**
  String get reproSignAndLock;

  /// No description provided for @reproSignedAndLocked.
  ///
  /// In en, this message translates to:
  /// **'Signed & Locked'**
  String get reproSignedAndLocked;

  /// No description provided for @reproExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get reproExportPdf;

  /// No description provided for @reproNoCasesYet.
  ///
  /// In en, this message translates to:
  /// **'No reproductive cases recorded yet.'**
  String get reproNoCasesYet;

  /// No description provided for @reproNoVisitsYet.
  ///
  /// In en, this message translates to:
  /// **'No visits recorded yet.'**
  String get reproNoVisitsYet;

  /// No description provided for @reproSelectFemalePatient.
  ///
  /// In en, this message translates to:
  /// **'Select female patient'**
  String get reproSelectFemalePatient;

  /// No description provided for @reproAutoEddHint.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to auto-calculate by species'**
  String get reproAutoEddHint;

  /// No description provided for @reproSaveVisit.
  ///
  /// In en, this message translates to:
  /// **'Save Visit'**
  String get reproSaveVisit;

  /// No description provided for @reproUploadUltrasound.
  ///
  /// In en, this message translates to:
  /// **'Upload Ultrasound'**
  String get reproUploadUltrasound;

  /// No description provided for @reproAdministerDose.
  ///
  /// In en, this message translates to:
  /// **'Administer Dose'**
  String get reproAdministerDose;

  /// No description provided for @clients.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get clients;

  /// No description provided for @clientsDirectory.
  ///
  /// In en, this message translates to:
  /// **'Clients & Owners'**
  String get clientsDirectory;

  /// No description provided for @manageClientsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pet owners, stables, and livestock accounts'**
  String get manageClientsSubtitle;

  /// No description provided for @newClient.
  ///
  /// In en, this message translates to:
  /// **'New Client'**
  String get newClient;

  /// No description provided for @addNewClient.
  ///
  /// In en, this message translates to:
  /// **'Add New Client'**
  String get addNewClient;

  /// No description provided for @editClient.
  ///
  /// In en, this message translates to:
  /// **'Edit Client'**
  String get editClient;

  /// No description provided for @clientDetails.
  ///
  /// In en, this message translates to:
  /// **'Client Details'**
  String get clientDetails;

  /// No description provided for @searchClientsHint.
  ///
  /// In en, this message translates to:
  /// **'Search by client name, phone, or contact person...'**
  String get searchClientsHint;

  /// No description provided for @clientType.
  ///
  /// In en, this message translates to:
  /// **'Client Classification'**
  String get clientType;

  /// No description provided for @individualOwner.
  ///
  /// In en, this message translates to:
  /// **'Individual Owner'**
  String get individualOwner;

  /// No description provided for @farmManager.
  ///
  /// In en, this message translates to:
  /// **'Farm Manager'**
  String get farmManager;

  /// No description provided for @livestockEnterprise.
  ///
  /// In en, this message translates to:
  /// **'Livestock Enterprise'**
  String get livestockEnterprise;

  /// No description provided for @contactPerson.
  ///
  /// In en, this message translates to:
  /// **'Contact Person'**
  String get contactPerson;

  /// No description provided for @contactPersonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Stable Manager or Representative'**
  String get contactPersonHint;

  /// No description provided for @secondaryPhone.
  ///
  /// In en, this message translates to:
  /// **'Secondary Phone'**
  String get secondaryPhone;

  /// No description provided for @secondaryPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. +971 55 987 6543'**
  String get secondaryPhoneHint;

  /// No description provided for @clientNotes.
  ///
  /// In en, this message translates to:
  /// **'Account & Handling Notes'**
  String get clientNotes;

  /// No description provided for @clientNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Biosecurity notes, gate access, or billing preferences...'**
  String get clientNotesHint;

  /// No description provided for @selectClient.
  ///
  /// In en, this message translates to:
  /// **'Select Owner / Client'**
  String get selectClient;

  /// No description provided for @selectClientHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to select registered client...'**
  String get selectClientHint;

  /// No description provided for @pleaseSelectClient.
  ///
  /// In en, this message translates to:
  /// **'Please select an owner / client'**
  String get pleaseSelectClient;

  /// No description provided for @noClientsYet.
  ///
  /// In en, this message translates to:
  /// **'No clients in this clinic yet'**
  String get noClientsYet;

  /// No description provided for @noClientsMatching.
  ///
  /// In en, this message translates to:
  /// **'No clients matching \"{query}\"'**
  String noClientsMatching(String query);

  /// No description provided for @noClientsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap \"+ New Client\" below to register your first owner or farm account.'**
  String get noClientsEmptySubtitle;

  /// No description provided for @clientSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Client saved and queued for sync!'**
  String get clientSavedSuccess;

  /// No description provided for @clientUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Client updated and queued for sync!'**
  String get clientUpdatedSuccess;

  /// No description provided for @registeredPatients.
  ///
  /// In en, this message translates to:
  /// **'Registered Patients'**
  String get registeredPatients;

  /// No description provided for @noPatientsForClient.
  ///
  /// In en, this message translates to:
  /// **'No animals registered under this client yet.'**
  String get noPatientsForClient;

  /// No description provided for @addPatientForClient.
  ///
  /// In en, this message translates to:
  /// **'Add Animal'**
  String get addPatientForClient;

  /// No description provided for @patientsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} patients'**
  String patientsCountLabel(int count);

  /// No description provided for @changeClient.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeClient;

  /// No description provided for @tapToSelectClient.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose client or + to add new'**
  String get tapToSelectClient;

  /// No description provided for @phoneMinLengthError.
  ///
  /// In en, this message translates to:
  /// **'Phone number must be at least 3 characters'**
  String get phoneMinLengthError;

  /// No description provided for @phoneMaxLengthError.
  ///
  /// In en, this message translates to:
  /// **'Phone number cannot exceed 32 characters'**
  String get phoneMaxLengthError;

  /// No description provided for @addressMaxLengthError.
  ///
  /// In en, this message translates to:
  /// **'Address cannot exceed 255 characters'**
  String get addressMaxLengthError;

  /// No description provided for @medicationScheduleTab.
  ///
  /// In en, this message translates to:
  /// **'Medication Schedule'**
  String get medicationScheduleTab;

  /// No description provided for @addMedicationCourse.
  ///
  /// In en, this message translates to:
  /// **'Add Medication Course'**
  String get addMedicationCourse;

  /// No description provided for @startMedicationCourse.
  ///
  /// In en, this message translates to:
  /// **'Start Medication Course'**
  String get startMedicationCourse;

  /// No description provided for @firstDoseAdministeredNowHint.
  ///
  /// In en, this message translates to:
  /// **'First dose is administered now; remaining doses are scheduled automatically.'**
  String get firstDoseAdministeredNowHint;

  /// No description provided for @activeMedicationsOnPatient.
  ///
  /// In en, this message translates to:
  /// **'Active Medications Already Prescribed'**
  String get activeMedicationsOnPatient;

  /// No description provided for @selectMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication / Product'**
  String get selectMedication;

  /// No description provided for @doseQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Dose Quantity'**
  String get doseQuantityLabel;

  /// No description provided for @routeLabel.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get routeLabel;

  /// No description provided for @frequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequencyLabel;

  /// No description provided for @durationDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (Days)'**
  String get durationDaysLabel;

  /// No description provided for @instructionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Instructions / Notes'**
  String get instructionsLabel;

  /// No description provided for @freqOnce.
  ///
  /// In en, this message translates to:
  /// **'Single Dose (Once)'**
  String get freqOnce;

  /// No description provided for @freqQ6h.
  ///
  /// In en, this message translates to:
  /// **'Every 6 Hours (q6h)'**
  String get freqQ6h;

  /// No description provided for @freqQ8h.
  ///
  /// In en, this message translates to:
  /// **'Every 8 Hours (q8h)'**
  String get freqQ8h;

  /// No description provided for @freqQ12h.
  ///
  /// In en, this message translates to:
  /// **'Every 12 Hours (q12h)'**
  String get freqQ12h;

  /// No description provided for @freqQ24h.
  ///
  /// In en, this message translates to:
  /// **'Once Daily (q24h)'**
  String get freqQ24h;

  /// No description provided for @freqQ48h.
  ///
  /// In en, this message translates to:
  /// **'Every 48 Hours (q48h)'**
  String get freqQ48h;

  /// No description provided for @startCourseAndGiveFirst.
  ///
  /// In en, this message translates to:
  /// **'Start Course & Give Dose #1'**
  String get startCourseAndGiveFirst;

  /// No description provided for @noMedicationCoursesYet.
  ///
  /// In en, this message translates to:
  /// **'No medication courses prescribed yet.'**
  String get noMedicationCoursesYet;

  /// No description provided for @administerNow.
  ///
  /// In en, this message translates to:
  /// **'Administer'**
  String get administerNow;

  /// No description provided for @skipDose.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipDose;

  /// No description provided for @stopCourse.
  ///
  /// In en, this message translates to:
  /// **'Stop Course'**
  String get stopCourse;

  /// No description provided for @doseStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get doseStatusPending;

  /// No description provided for @doseStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get doseStatusOverdue;

  /// No description provided for @doseStatusAdministered.
  ///
  /// In en, this message translates to:
  /// **'Administered'**
  String get doseStatusAdministered;

  /// No description provided for @doseStatusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get doseStatusSkipped;

  /// No description provided for @doseStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get doseStatusCancelled;

  /// No description provided for @courseStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get courseStatusActive;

  /// No description provided for @courseStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get courseStatusCompleted;

  /// No description provided for @courseStatusDiscontinued.
  ///
  /// In en, this message translates to:
  /// **'Discontinued'**
  String get courseStatusDiscontinued;

  /// No description provided for @confirmAdministerDose.
  ///
  /// In en, this message translates to:
  /// **'Confirm Dose Administration'**
  String get confirmAdministerDose;

  /// No description provided for @skipReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason for Skipping'**
  String get skipReasonLabel;

  /// No description provided for @stopCourseReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason for Stopping Course'**
  String get stopCourseReasonLabel;

  /// No description provided for @reasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a reason.'**
  String get reasonRequired;

  /// No description provided for @medicationCourseCreated.
  ///
  /// In en, this message translates to:
  /// **'Medication course started & dose #1 logged.'**
  String get medicationCourseCreated;

  /// No description provided for @scheduledDoseAdministered.
  ///
  /// In en, this message translates to:
  /// **'Scheduled dose administered.'**
  String get scheduledDoseAdministered;

  /// No description provided for @scheduledDoseSkipped.
  ///
  /// In en, this message translates to:
  /// **'Scheduled dose marked as skipped.'**
  String get scheduledDoseSkipped;

  /// No description provided for @medicationCourseStopped.
  ///
  /// In en, this message translates to:
  /// **'Medication course stopped.'**
  String get medicationCourseStopped;

  /// No description provided for @medicationRemindersSettings.
  ///
  /// In en, this message translates to:
  /// **'Medication Dose Reminders'**
  String get medicationRemindersSettings;

  /// No description provided for @medicationRemindersHint.
  ///
  /// In en, this message translates to:
  /// **'Alert before scheduled doses & daily shift times'**
  String get medicationRemindersHint;

  /// No description provided for @remindBeforeDoseMinutes.
  ///
  /// In en, this message translates to:
  /// **'Remind Before Dose (Minutes)'**
  String get remindBeforeDoseMinutes;

  /// No description provided for @dailyShiftReminderTimes.
  ///
  /// In en, this message translates to:
  /// **'Daily Shift Reminder Times'**
  String get dailyShiftReminderTimes;

  /// No description provided for @addReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Add Time'**
  String get addReminderTime;

  /// No description provided for @medicationRemindersUpdated.
  ///
  /// In en, this message translates to:
  /// **'Medication reminder settings updated.'**
  String get medicationRemindersUpdated;

  /// No description provided for @doseAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a dose > 0'**
  String get doseAmountRequired;

  /// No description provided for @durationDaysRangeError.
  ///
  /// In en, this message translates to:
  /// **'Enter 1–90 days'**
  String get durationDaysRangeError;

  /// No description provided for @medicationLabel.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get medicationLabel;

  /// No description provided for @doseNotPendingError.
  ///
  /// In en, this message translates to:
  /// **'This scheduled dose is no longer pending.'**
  String get doseNotPendingError;

  /// No description provided for @medicationOrderNotActiveError.
  ///
  /// In en, this message translates to:
  /// **'This medication course is no longer active.'**
  String get medicationOrderNotActiveError;

  /// No description provided for @medicationActionFailedError.
  ///
  /// In en, this message translates to:
  /// **'Could not complete this medication action. Please try again.'**
  String get medicationActionFailedError;

  /// No description provided for @clinicalPlanTab.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get clinicalPlanTab;

  /// No description provided for @clinicalPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Clinical Care Plan'**
  String get clinicalPlanTitle;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @myPlanScope.
  ///
  /// In en, this message translates to:
  /// **'My Plan'**
  String get myPlanScope;

  /// No description provided for @allClinicScope.
  ///
  /// In en, this message translates to:
  /// **'All Clinic'**
  String get allClinicScope;

  /// No description provided for @scheduleTaskShort.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get scheduleTaskShort;

  /// No description provided for @scheduleCareTask.
  ///
  /// In en, this message translates to:
  /// **'Schedule Care Task'**
  String get scheduleCareTask;

  /// No description provided for @noClinicalPlanItems.
  ///
  /// In en, this message translates to:
  /// **'No clinical tasks or scheduled visits for this day.'**
  String get noClinicalPlanItems;

  /// No description provided for @casesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Cases'**
  String casesCountLabel(int count);

  /// No description provided for @pendingTasksCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Pending'**
  String pendingTasksCountLabel(int count);

  /// No description provided for @completedTasksCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Done'**
  String completedTasksCountLabel(int count);

  /// No description provided for @pendingMedsBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} Meds'**
  String pendingMedsBadge(int count);

  /// No description provided for @reproductiveFollowupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reproductive Follow-ups'**
  String get reproductiveFollowupsTitle;

  /// No description provided for @openCase.
  ///
  /// In en, this message translates to:
  /// **'Open Case'**
  String get openCase;

  /// No description provided for @openVisit.
  ///
  /// In en, this message translates to:
  /// **'Open Visit'**
  String get openVisit;

  /// No description provided for @freeIncluded.
  ///
  /// In en, this message translates to:
  /// **'Free / Included'**
  String get freeIncluded;

  /// No description provided for @markCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark Completed'**
  String get markCompleted;

  /// No description provided for @rescheduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get rescheduleLabel;

  /// No description provided for @skipLabel.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipLabel;

  /// No description provided for @cancelSeriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Cancel Series'**
  String get cancelSeriesLabel;

  /// No description provided for @cancelSeriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Remaining Series'**
  String get cancelSeriesTitle;

  /// No description provided for @cancelSeriesConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel all remaining pending tasks in this recurring series?'**
  String get cancelSeriesConfirm;

  /// No description provided for @confirmCancelSeries.
  ///
  /// In en, this message translates to:
  /// **'Cancel Series'**
  String get confirmCancelSeries;

  /// No description provided for @completeCareTask.
  ///
  /// In en, this message translates to:
  /// **'Complete Care Task'**
  String get completeCareTask;

  /// No description provided for @invoicePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Price'**
  String get invoicePriceLabel;

  /// No description provided for @completionNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Completion Notes (Optional)'**
  String get completionNotesOptional;

  /// No description provided for @skipCareTask.
  ///
  /// In en, this message translates to:
  /// **'Skip Care Task'**
  String get skipCareTask;

  /// No description provided for @confirmSkip.
  ///
  /// In en, this message translates to:
  /// **'Confirm Skip'**
  String get confirmSkip;

  /// No description provided for @clinicalCaseLabel.
  ///
  /// In en, this message translates to:
  /// **'Clinical Case'**
  String get clinicalCaseLabel;

  /// No description provided for @clinicServiceOptional.
  ///
  /// In en, this message translates to:
  /// **'Clinic Service (Optional)'**
  String get clinicServiceOptional;

  /// No description provided for @customTaskManual.
  ///
  /// In en, this message translates to:
  /// **'Custom Task (Manual Entry)'**
  String get customTaskManual;

  /// No description provided for @careTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Task Title'**
  String get careTaskTitle;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get requiredField;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceLabel;

  /// No description provided for @optionalTime.
  ///
  /// In en, this message translates to:
  /// **'Time (Optional)'**
  String get optionalTime;

  /// No description provided for @recurrenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Recurrence'**
  String get recurrenceLabel;

  /// No description provided for @occurrencesLabel.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get occurrencesLabel;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get notesOptional;

  /// No description provided for @selectCaseRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select an active clinical case.'**
  String get selectCaseRequired;

  /// No description provided for @careCategoryWoundCare.
  ///
  /// In en, this message translates to:
  /// **'Wound Care / Dressing'**
  String get careCategoryWoundCare;

  /// No description provided for @careCategoryClinicalCheck.
  ///
  /// In en, this message translates to:
  /// **'Clinical Check'**
  String get careCategoryClinicalCheck;

  /// No description provided for @careCategoryFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Follow-up Exam'**
  String get careCategoryFollowUp;

  /// No description provided for @careCategorySurgery.
  ///
  /// In en, this message translates to:
  /// **'Surgery / Suturing'**
  String get careCategorySurgery;

  /// No description provided for @careCategorySutureRemoval.
  ///
  /// In en, this message translates to:
  /// **'Suture Removal'**
  String get careCategorySutureRemoval;

  /// No description provided for @careCategoryLabSample.
  ///
  /// In en, this message translates to:
  /// **'Lab Sample'**
  String get careCategoryLabSample;

  /// No description provided for @careCategoryImaging.
  ///
  /// In en, this message translates to:
  /// **'Ultrasound / Imaging'**
  String get careCategoryImaging;

  /// No description provided for @careCategoryVaccination.
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get careCategoryVaccination;

  /// No description provided for @careCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get careCategoryOther;

  /// No description provided for @recurrenceOnce.
  ///
  /// In en, this message translates to:
  /// **'One-time'**
  String get recurrenceOnce;

  /// No description provided for @recurrenceDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get recurrenceDaily;

  /// No description provided for @recurrenceEvery2Days.
  ///
  /// In en, this message translates to:
  /// **'Every 2 Days'**
  String get recurrenceEvery2Days;

  /// No description provided for @recurrenceEvery3Days.
  ///
  /// In en, this message translates to:
  /// **'Every 3 Days'**
  String get recurrenceEvery3Days;

  /// No description provided for @recurrenceWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get recurrenceWeekly;

  /// No description provided for @careTaskStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get careTaskStatusPending;

  /// No description provided for @careTaskStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get careTaskStatusCompleted;

  /// No description provided for @careTaskStatusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get careTaskStatusSkipped;

  /// No description provided for @careTaskStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get careTaskStatusCancelled;

  /// No description provided for @visitDateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Visit Date & Time'**
  String get visitDateAndTime;

  /// No description provided for @carePlanRemindersToggle.
  ///
  /// In en, this message translates to:
  /// **'Clinical Care Plan Reminders'**
  String get carePlanRemindersToggle;

  /// No description provided for @billingFoundationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Billing Foundations'**
  String get billingFoundationsTitle;

  /// No description provided for @suppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get suppliersTitle;

  /// No description provided for @taxesTitle.
  ///
  /// In en, this message translates to:
  /// **'Taxes'**
  String get taxesTitle;

  /// No description provided for @discountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get discountsTitle;

  /// No description provided for @addSupplier.
  ///
  /// In en, this message translates to:
  /// **'Add Supplier'**
  String get addSupplier;

  /// No description provided for @editSupplier.
  ///
  /// In en, this message translates to:
  /// **'Edit Supplier'**
  String get editSupplier;

  /// No description provided for @saveSupplier.
  ///
  /// In en, this message translates to:
  /// **'Save Supplier'**
  String get saveSupplier;

  /// No description provided for @supplierName.
  ///
  /// In en, this message translates to:
  /// **'Supplier Name'**
  String get supplierName;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @taxNumber.
  ///
  /// In en, this message translates to:
  /// **'Tax Number'**
  String get taxNumber;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLabel;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @searchSuppliersHint.
  ///
  /// In en, this message translates to:
  /// **'Search suppliers...'**
  String get searchSuppliersHint;

  /// No description provided for @noSuppliersFound.
  ///
  /// In en, this message translates to:
  /// **'No suppliers found'**
  String get noSuppliersFound;

  /// No description provided for @supplierSaved.
  ///
  /// In en, this message translates to:
  /// **'Supplier saved'**
  String get supplierSaved;

  /// No description provided for @supplierArchived.
  ///
  /// In en, this message translates to:
  /// **'Supplier archived'**
  String get supplierArchived;

  /// No description provided for @addTax.
  ///
  /// In en, this message translates to:
  /// **'Add Tax'**
  String get addTax;

  /// No description provided for @editTax.
  ///
  /// In en, this message translates to:
  /// **'Edit Tax'**
  String get editTax;

  /// No description provided for @saveTax.
  ///
  /// In en, this message translates to:
  /// **'Save Tax'**
  String get saveTax;

  /// No description provided for @taxName.
  ///
  /// In en, this message translates to:
  /// **'Tax Name'**
  String get taxName;

  /// No description provided for @taxRatePercent.
  ///
  /// In en, this message translates to:
  /// **'Rate (%)'**
  String get taxRatePercent;

  /// No description provided for @noTaxesFound.
  ///
  /// In en, this message translates to:
  /// **'No tax rules found'**
  String get noTaxesFound;

  /// No description provided for @taxSaved.
  ///
  /// In en, this message translates to:
  /// **'Tax saved'**
  String get taxSaved;

  /// No description provided for @taxArchived.
  ///
  /// In en, this message translates to:
  /// **'Tax archived'**
  String get taxArchived;

  /// No description provided for @addDiscount.
  ///
  /// In en, this message translates to:
  /// **'Add Discount'**
  String get addDiscount;

  /// No description provided for @editDiscount.
  ///
  /// In en, this message translates to:
  /// **'Edit Discount'**
  String get editDiscount;

  /// No description provided for @saveDiscount.
  ///
  /// In en, this message translates to:
  /// **'Save Discount'**
  String get saveDiscount;

  /// No description provided for @discountName.
  ///
  /// In en, this message translates to:
  /// **'Discount Name'**
  String get discountName;

  /// No description provided for @discountType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get discountType;

  /// No description provided for @discountValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get discountValue;

  /// No description provided for @discountPercentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get discountPercentage;

  /// No description provided for @discountFixedAmount.
  ///
  /// In en, this message translates to:
  /// **'Fixed Amount'**
  String get discountFixedAmount;

  /// No description provided for @noDiscountsFound.
  ///
  /// In en, this message translates to:
  /// **'No discount rules found'**
  String get noDiscountsFound;

  /// No description provided for @discountSaved.
  ///
  /// In en, this message translates to:
  /// **'Discount saved'**
  String get discountSaved;

  /// No description provided for @discountArchived.
  ///
  /// In en, this message translates to:
  /// **'Discount archived'**
  String get discountArchived;

  /// No description provided for @billingScopeLabel.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get billingScopeLabel;

  /// No description provided for @billingScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get billingScopeAll;

  /// No description provided for @billingScopeBoth.
  ///
  /// In en, this message translates to:
  /// **'Sales & Purchases'**
  String get billingScopeBoth;

  /// No description provided for @billingScopeSales.
  ///
  /// In en, this message translates to:
  /// **'Sales Only'**
  String get billingScopeSales;

  /// No description provided for @billingScopePurchases.
  ///
  /// In en, this message translates to:
  /// **'Purchases Only'**
  String get billingScopePurchases;

  /// No description provided for @activeLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeLabel;

  /// No description provided for @inactiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactiveLabel;

  /// No description provided for @archiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archiveAction;

  /// No description provided for @requiredFieldError.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredFieldError;

  /// No description provided for @invalidNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get invalidNumberError;

  /// No description provided for @percentageRangeError.
  ///
  /// In en, this message translates to:
  /// **'Percentage must be between 0 and 100'**
  String get percentageRangeError;

  /// No description provided for @nonNegativeNumberError.
  ///
  /// In en, this message translates to:
  /// **'Value must be 0 or greater'**
  String get nonNegativeNumberError;

  /// No description provided for @purchasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Invoices'**
  String get purchasesTitle;

  /// No description provided for @newPurchaseTitle.
  ///
  /// In en, this message translates to:
  /// **'New Purchase Invoice'**
  String get newPurchaseTitle;

  /// No description provided for @editPurchaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Purchase Invoice'**
  String get editPurchaseTitle;

  /// No description provided for @purchaseDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Invoice'**
  String get purchaseDetailTitle;

  /// No description provided for @searchPurchasesHint.
  ///
  /// In en, this message translates to:
  /// **'Search invoice # or supplier...'**
  String get searchPurchasesHint;

  /// No description provided for @allFilter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allFilter;

  /// No description provided for @purchaseStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get purchaseStatusDraft;

  /// No description provided for @purchaseStatusPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get purchaseStatusPosted;

  /// No description provided for @purchaseStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get purchaseStatusCancelled;

  /// No description provided for @paymentStatusUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get paymentStatusUnpaid;

  /// No description provided for @paymentStatusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get paymentStatusPartial;

  /// No description provided for @paymentStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paymentStatusPaid;

  /// No description provided for @noPurchasesFound.
  ///
  /// In en, this message translates to:
  /// **'No purchase invoices found'**
  String get noPurchasesFound;

  /// No description provided for @itemsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'items'**
  String get itemsCountLabel;

  /// No description provided for @retryAction.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryAction;

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @saveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveAction;

  /// No description provided for @deleteDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Draft'**
  String get deleteDraftTitle;

  /// No description provided for @deleteDraftConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this draft invoice?'**
  String get deleteDraftConfirm;

  /// No description provided for @purchasePostedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase invoice posted and stock received'**
  String get purchasePostedSuccess;

  /// No description provided for @purchaseSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase invoice saved as draft'**
  String get purchaseSavedSuccess;

  /// No description provided for @purchaseDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Draft purchase invoice deleted'**
  String get purchaseDeletedSuccess;

  /// No description provided for @postAndReceiveAction.
  ///
  /// In en, this message translates to:
  /// **'Post & Receive Stock'**
  String get postAndReceiveAction;

  /// No description provided for @recordPaymentAction.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get recordPaymentAction;

  /// No description provided for @paymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Payment Amount'**
  String get paymentAmount;

  /// No description provided for @paymentExceedsRemainingError.
  ///
  /// In en, this message translates to:
  /// **'Amount exceeds remaining balance'**
  String get paymentExceedsRemainingError;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @paymentMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentMethodCash;

  /// No description provided for @paymentMethodBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get paymentMethodBankTransfer;

  /// No description provided for @paymentMethodCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get paymentMethodCard;

  /// No description provided for @paymentMethodCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get paymentMethodCheck;

  /// No description provided for @referenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Reference Number'**
  String get referenceNumber;

  /// No description provided for @paymentRecordedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded successfully'**
  String get paymentRecordedSuccess;

  /// No description provided for @invoiceItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice Items'**
  String get invoiceItemsTitle;

  /// No description provided for @taxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get taxLabel;

  /// No description provided for @expiryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get expiryDateLabel;

  /// No description provided for @paymentsHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments History'**
  String get paymentsHistoryTitle;

  /// No description provided for @noPaymentsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No payments recorded yet'**
  String get noPaymentsRecorded;

  /// No description provided for @invoiceDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Date'**
  String get invoiceDateLabel;

  /// No description provided for @subtotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotalLabel;

  /// No description provided for @discountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discountLabel;

  /// No description provided for @totalAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmountLabel;

  /// No description provided for @paidAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid Amount'**
  String get paidAmountLabel;

  /// No description provided for @remainingBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining Balance'**
  String get remainingBalanceLabel;

  /// No description provided for @searchMedicationHint.
  ///
  /// In en, this message translates to:
  /// **'Search medication by name or SKU...'**
  String get searchMedicationHint;

  /// No description provided for @supplierRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please select a supplier'**
  String get supplierRequiredError;

  /// No description provided for @invoiceItemsRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one item'**
  String get invoiceItemsRequiredError;

  /// No description provided for @batchAndExpiryRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Batch number and expiry date are required to post'**
  String get batchAndExpiryRequiredError;

  /// No description provided for @selectSupplierHint.
  ///
  /// In en, this message translates to:
  /// **'Select Supplier'**
  String get selectSupplierHint;

  /// No description provided for @supplierInvoiceNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier Invoice #'**
  String get supplierInvoiceNumberLabel;

  /// No description provided for @addMedicationAction.
  ///
  /// In en, this message translates to:
  /// **'Add Medication'**
  String get addMedicationAction;

  /// No description provided for @noItemsAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No items added yet. Tap Add Medication above.'**
  String get noItemsAddedYet;

  /// No description provided for @splitBatchAction.
  ///
  /// In en, this message translates to:
  /// **'+ Split Batch'**
  String get splitBatchAction;

  /// No description provided for @qtyContainersLabel.
  ///
  /// In en, this message translates to:
  /// **'Qty (Containers)'**
  String get qtyContainersLabel;

  /// No description provided for @unitPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Container Price'**
  String get unitPriceLabel;

  /// No description provided for @autoBatchAction.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoBatchAction;

  /// No description provided for @noTaxOption.
  ///
  /// In en, this message translates to:
  /// **'No Tax (0%)'**
  String get noTaxOption;

  /// No description provided for @savedDiscountRuleLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved Discount Rule'**
  String get savedDiscountRuleLabel;

  /// No description provided for @manualDiscountOption.
  ///
  /// In en, this message translates to:
  /// **'None / Manual Discount'**
  String get manualDiscountOption;

  /// No description provided for @discountTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount Type'**
  String get discountTypeLabel;

  /// No description provided for @noDiscountOption.
  ///
  /// In en, this message translates to:
  /// **'No Discount'**
  String get noDiscountOption;

  /// No description provided for @discountFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed Amount'**
  String get discountFixed;

  /// No description provided for @initialPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Initial Payment (Applied when Posted)'**
  String get initialPaymentLabel;

  /// No description provided for @saveAsDraftAction.
  ///
  /// In en, this message translates to:
  /// **'Save as Draft'**
  String get saveAsDraftAction;

  /// No description provided for @saveAndPostAction.
  ///
  /// In en, this message translates to:
  /// **'Save & Post'**
  String get saveAndPostAction;

  /// No description provided for @paymentStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get paymentStatusLabel;

  /// No description provided for @deferredUnpaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Deferred (Unpaid)'**
  String get deferredUnpaidLabel;

  /// No description provided for @paymentDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get paymentDueDateLabel;

  /// No description provided for @inventoryProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy & Products'**
  String get inventoryProductsTitle;

  /// No description provided for @searchProductsHint.
  ///
  /// In en, this message translates to:
  /// **'Search product by name or SKU...'**
  String get searchProductsHint;

  /// No description provided for @noProductsFound.
  ///
  /// In en, this message translates to:
  /// **'No products found'**
  String get noProductsFound;

  /// No description provided for @productDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetailsTitle;

  /// No description provided for @editProductTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get editProductTitle;

  /// No description provided for @currentBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get currentBalanceLabel;

  /// No description provided for @reorderPointLabel.
  ///
  /// In en, this message translates to:
  /// **'Reorder Point'**
  String get reorderPointLabel;

  /// No description provided for @defaultTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Tax'**
  String get defaultTaxLabel;

  /// No description provided for @defaultPurchasePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Purchase Price'**
  String get defaultPurchasePriceLabel;

  /// No description provided for @sellingPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Selling Price'**
  String get sellingPriceLabel;

  /// No description provided for @contentPerContainerLabel.
  ///
  /// In en, this message translates to:
  /// **'Content / Container'**
  String get contentPerContainerLabel;

  /// No description provided for @packageDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Package Description'**
  String get packageDescriptionLabel;

  /// No description provided for @baseUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Base Unit'**
  String get baseUnitLabel;

  /// No description provided for @skuLabel.
  ///
  /// In en, this message translates to:
  /// **'SKU / Code'**
  String get skuLabel;

  /// No description provided for @productNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productNameLabel;

  /// No description provided for @recentMovementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Stock Movements'**
  String get recentMovementsTitle;

  /// No description provided for @noMovementsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No movements recorded yet'**
  String get noMovementsRecorded;

  /// No description provided for @productUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Product updated successfully'**
  String get productUpdatedSuccess;

  /// No description provided for @lowStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get lowStockLabel;

  /// No description provided for @movementStockIntake.
  ///
  /// In en, this message translates to:
  /// **'Stock Intake'**
  String get movementStockIntake;

  /// No description provided for @movementDispense.
  ///
  /// In en, this message translates to:
  /// **'Dispense'**
  String get movementDispense;

  /// No description provided for @movementDoseAdministered.
  ///
  /// In en, this message translates to:
  /// **'Dose Administered'**
  String get movementDoseAdministered;

  /// No description provided for @movementWasteDiscard.
  ///
  /// In en, this message translates to:
  /// **'Waste / Discard'**
  String get movementWasteDiscard;

  /// No description provided for @movementAuditAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Audit Adjustment'**
  String get movementAuditAdjustment;

  /// No description provided for @movementTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get movementTransfer;

  /// No description provided for @salesInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales Invoices'**
  String get salesInvoicesTitle;

  /// No description provided for @casesPendingBilling.
  ///
  /// In en, this message translates to:
  /// **'Pending Cases'**
  String get casesPendingBilling;

  /// No description provided for @newSalesInvoice.
  ///
  /// In en, this message translates to:
  /// **'New Sale'**
  String get newSalesInvoice;

  /// No description provided for @editSalesInvoice.
  ///
  /// In en, this message translates to:
  /// **'Edit Sales Invoice'**
  String get editSalesInvoice;

  /// No description provided for @searchSalesHint.
  ///
  /// In en, this message translates to:
  /// **'Invoice #, client, or case #...'**
  String get searchSalesHint;

  /// No description provided for @invoiceStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get invoiceStatusDraft;

  /// No description provided for @invoiceStatusPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get invoiceStatusPosted;

  /// No description provided for @noSalesInvoicesYet.
  ///
  /// In en, this message translates to:
  /// **'No sales invoices yet'**
  String get noSalesInvoicesYet;

  /// No description provided for @noCasesPendingBilling.
  ///
  /// In en, this message translates to:
  /// **'No cases pending billing'**
  String get noCasesPendingBilling;

  /// No description provided for @unbilledItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'unbilled item(s)'**
  String get unbilledItemsLabel;

  /// No description provided for @billCaseAction.
  ///
  /// In en, this message translates to:
  /// **'Bill Case'**
  String get billCaseAction;

  /// No description provided for @salesFormValidationError.
  ///
  /// In en, this message translates to:
  /// **'Select a client and add at least one item.'**
  String get salesFormValidationError;

  /// No description provided for @salesInvoiceSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sales invoice saved as draft'**
  String get salesInvoiceSavedSuccess;

  /// No description provided for @salesInvoicePostedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sales invoice posted successfully'**
  String get salesInvoicePostedSuccess;

  /// No description provided for @clientLabel.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get clientLabel;

  /// No description provided for @patientLabel.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patientLabel;

  /// No description provided for @caseLabel.
  ///
  /// In en, this message translates to:
  /// **'Case'**
  String get caseLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @addServiceAction.
  ///
  /// In en, this message translates to:
  /// **'Add Service'**
  String get addServiceAction;

  /// No description provided for @addPharmacyBoxAction.
  ///
  /// In en, this message translates to:
  /// **'Add Medicine'**
  String get addPharmacyBoxAction;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLabel;

  /// No description provided for @noTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'No Tax (0%)'**
  String get noTaxLabel;

  /// No description provided for @noneLabel.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneLabel;

  /// No description provided for @paidInFullLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid in Full'**
  String get paidInFullLabel;

  /// No description provided for @partialPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Partial Payment'**
  String get partialPaymentLabel;

  /// No description provided for @grandTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotalLabel;

  /// No description provided for @saveDraftAction.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraftAction;

  /// No description provided for @postInvoiceAction.
  ///
  /// In en, this message translates to:
  /// **'Post Invoice'**
  String get postInvoiceAction;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @paymentMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethodLabel;

  /// No description provided for @pharmacySaleAction.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy Sale'**
  String get pharmacySaleAction;

  /// No description provided for @clinicalInvoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Clinical Invoice'**
  String get clinicalInvoiceLabel;

  /// No description provided for @allTypesFilter.
  ///
  /// In en, this message translates to:
  /// **'All Types'**
  String get allTypesFilter;

  /// No description provided for @clinicalTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Clinical'**
  String get clinicalTypeLabel;

  /// No description provided for @pharmacyTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get pharmacyTypeLabel;

  /// No description provided for @walkInCustomerLabel.
  ///
  /// In en, this message translates to:
  /// **'Walk-in Customer'**
  String get walkInCustomerLabel;

  /// No description provided for @registeredClientLabel.
  ///
  /// In en, this message translates to:
  /// **'Registered Client'**
  String get registeredClientLabel;

  /// No description provided for @customerNameOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer Name (Optional)'**
  String get customerNameOptionalLabel;

  /// No description provided for @customerPhoneOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer Phone (Optional)'**
  String get customerPhoneOptionalLabel;

  /// No description provided for @customerLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customerLabel;

  /// No description provided for @purchaseReturnsTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Returns'**
  String get purchaseReturnsTitle;

  /// No description provided for @newPurchaseReturn.
  ///
  /// In en, this message translates to:
  /// **'New Purchase Return'**
  String get newPurchaseReturn;

  /// No description provided for @invoiceLinkedReturn.
  ///
  /// In en, this message translates to:
  /// **'Invoice-Linked'**
  String get invoiceLinkedReturn;

  /// No description provided for @standaloneReturn.
  ///
  /// In en, this message translates to:
  /// **'Standalone'**
  String get standaloneReturn;

  /// No description provided for @returnDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Return Date'**
  String get returnDateLabel;

  /// No description provided for @returnReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Return Reason'**
  String get returnReasonLabel;

  /// No description provided for @sealedStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Sealed'**
  String get sealedStockLabel;

  /// No description provided for @maxReturnableLabel.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get maxReturnableLabel;

  /// No description provided for @expiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expiredLabel;

  /// No description provided for @creditAppliedLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit Applied'**
  String get creditAppliedLabel;

  /// No description provided for @refundableAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Refundable'**
  String get refundableAmountLabel;

  /// No description provided for @refundedAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get refundedAmountLabel;

  /// No description provided for @remainingRefundLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining Refund'**
  String get remainingRefundLabel;

  /// No description provided for @recordRefundAction.
  ///
  /// In en, this message translates to:
  /// **'Record Refund'**
  String get recordRefundAction;

  /// No description provided for @postAndDeductAction.
  ///
  /// In en, this message translates to:
  /// **'Post & Deduct Stock'**
  String get postAndDeductAction;

  /// No description provided for @settledStatus.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settledStatus;

  /// No description provided for @partiallyReturnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Partially Returned'**
  String get partiallyReturnedLabel;

  /// No description provided for @fullyReturnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Fully Returned'**
  String get fullyReturnedLabel;

  /// No description provided for @createReturnAction.
  ///
  /// In en, this message translates to:
  /// **'Create Return'**
  String get createReturnAction;

  /// No description provided for @returnedAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returnedAmountLabel;

  /// No description provided for @netTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Net Total'**
  String get netTotalLabel;

  /// No description provided for @linkedReturnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Linked Returns'**
  String get linkedReturnsLabel;

  /// No description provided for @noPurchaseReturns.
  ///
  /// In en, this message translates to:
  /// **'No purchase returns found.'**
  String get noPurchaseReturns;

  /// No description provided for @selectPurchaseInvoicePrompt.
  ///
  /// In en, this message translates to:
  /// **'Select a posted purchase invoice'**
  String get selectPurchaseInvoicePrompt;

  /// No description provided for @addBatchToReturnPrompt.
  ///
  /// In en, this message translates to:
  /// **'Add sealed batch to return'**
  String get addBatchToReturnPrompt;

  /// No description provided for @purchaseReturnSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase return saved.'**
  String get purchaseReturnSavedSuccess;

  /// No description provided for @purchaseReturnPostedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase return posted and stock deducted.'**
  String get purchaseReturnPostedSuccess;

  /// No description provided for @purchaseReturnDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase return deleted.'**
  String get purchaseReturnDeletedSuccess;

  /// No description provided for @refundRecordedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Refund payment recorded.'**
  String get refundRecordedSuccess;

  /// No description provided for @stockAdjustmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock Adjustments'**
  String get stockAdjustmentsTitle;

  /// No description provided for @newStockAdjustment.
  ///
  /// In en, this message translates to:
  /// **'New Stock Adjustment'**
  String get newStockAdjustment;

  /// No description provided for @openingStockType.
  ///
  /// In en, this message translates to:
  /// **'Opening Stock'**
  String get openingStockType;

  /// No description provided for @increaseType.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increaseType;

  /// No description provided for @decreaseType.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decreaseType;

  /// No description provided for @noStockAdjustments.
  ///
  /// In en, this message translates to:
  /// **'No stock adjustments recorded yet.'**
  String get noStockAdjustments;

  /// No description provided for @adjustmentReasonRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (Required)'**
  String get adjustmentReasonRequiredLabel;

  /// No description provided for @stockAdjustmentSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Stock adjustment recorded.'**
  String get stockAdjustmentSavedSuccess;

  /// No description provided for @clientAttachmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Client Attachments'**
  String get clientAttachmentsTitle;

  /// No description provided for @clientAttachmentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Images and PDF documents attached to this client.'**
  String get clientAttachmentsSubtitle;

  /// No description provided for @addAttachmentAction.
  ///
  /// In en, this message translates to:
  /// **'Add Attachment'**
  String get addAttachmentAction;

  /// No description provided for @noClientAttachments.
  ///
  /// In en, this message translates to:
  /// **'No attachments uploaded for this client yet.'**
  String get noClientAttachments;

  /// No description provided for @cameraSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraSourceLabel;

  /// No description provided for @gallerySourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallerySourceLabel;

  /// No description provided for @pdfDocumentSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get pdfDocumentSourceLabel;

  /// No description provided for @attachmentTitleOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Title (Optional)'**
  String get attachmentTitleOptionalLabel;

  /// No description provided for @attachmentTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. National ID, Contract, Medical History PDF'**
  String get attachmentTitleHint;

  /// No description provided for @uploadAttachmentAction.
  ///
  /// In en, this message translates to:
  /// **'Upload Attachment'**
  String get uploadAttachmentAction;

  /// No description provided for @uploadingAttachment.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploadingAttachment;

  /// No description provided for @clientAttachmentUploadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Client attachment uploaded successfully.'**
  String get clientAttachmentUploadedSuccess;

  /// No description provided for @clientAttachmentDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Client attachment deleted successfully.'**
  String get clientAttachmentDeletedSuccess;

  /// No description provided for @deleteAttachmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Attachment'**
  String get deleteAttachmentTitle;

  /// No description provided for @deleteAttachmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this attachment?'**
  String get deleteAttachmentConfirm;

  /// No description provided for @pdfDocumentLabel.
  ///
  /// In en, this message translates to:
  /// **'PDF Document'**
  String get pdfDocumentLabel;

  /// No description provided for @imageAttachmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get imageAttachmentLabel;

  /// No description provided for @pendingSyncLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending Sync'**
  String get pendingSyncLabel;

  /// No description provided for @unableToOpenPdf.
  ///
  /// In en, this message translates to:
  /// **'Unable to open PDF document.'**
  String get unableToOpenPdf;

  /// No description provided for @unableToPickFile.
  ///
  /// In en, this message translates to:
  /// **'Unable to select file.'**
  String get unableToPickFile;

  /// No description provided for @caseNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Case Note / Handover Instructions'**
  String get caseNotesLabel;

  /// No description provided for @caseNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Add important instructions or context for doctors working on this case...'**
  String get caseNotesHint;

  /// No description provided for @medicationRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Medication Record (MAR)'**
  String get medicationRecordTitle;

  /// No description provided for @medicationRecordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clinic-wide medication courses, schedules & prescribers'**
  String get medicationRecordSubtitle;

  /// No description provided for @activeCoursesLabel.
  ///
  /// In en, this message translates to:
  /// **'Active Courses'**
  String get activeCoursesLabel;

  /// No description provided for @overdueDosesLabel.
  ///
  /// In en, this message translates to:
  /// **'Overdue Doses'**
  String get overdueDosesLabel;

  /// No description provided for @dueTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get dueTodayLabel;

  /// No description provided for @completedCoursesLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed Courses'**
  String get completedCoursesLabel;

  /// No description provided for @searchMedicationRecordHint.
  ///
  /// In en, this message translates to:
  /// **'Search patient, case #, medication, or doctor...'**
  String get searchMedicationRecordHint;

  /// No description provided for @allStatusesLabel.
  ///
  /// In en, this message translates to:
  /// **'All Statuses'**
  String get allStatusesLabel;

  /// No description provided for @allSchedulesLabel.
  ///
  /// In en, this message translates to:
  /// **'All Schedules'**
  String get allSchedulesLabel;

  /// No description provided for @overdueOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Overdue Only'**
  String get overdueOnlyLabel;

  /// No description provided for @fromToLabel.
  ///
  /// In en, this message translates to:
  /// **'From → To'**
  String get fromToLabel;

  /// No description provided for @prescribedByLabel.
  ///
  /// In en, this message translates to:
  /// **'Prescribed by'**
  String get prescribedByLabel;

  /// No description provided for @noMedicationRecordMatches.
  ///
  /// In en, this message translates to:
  /// **'No medication courses match your current filters.'**
  String get noMedicationRecordMatches;

  /// No description provided for @medFreqOnce.
  ///
  /// In en, this message translates to:
  /// **'Single Dose'**
  String get medFreqOnce;

  /// No description provided for @medFreqQ6h.
  ///
  /// In en, this message translates to:
  /// **'Every 6h (4x/day)'**
  String get medFreqQ6h;

  /// No description provided for @medFreqQ8h.
  ///
  /// In en, this message translates to:
  /// **'Every 8h (3x/day)'**
  String get medFreqQ8h;

  /// No description provided for @medFreqQ12h.
  ///
  /// In en, this message translates to:
  /// **'Every 12h (2x/day)'**
  String get medFreqQ12h;

  /// No description provided for @medFreqQ24h.
  ///
  /// In en, this message translates to:
  /// **'Once Daily'**
  String get medFreqQ24h;

  /// No description provided for @medFreqQ48h.
  ///
  /// In en, this message translates to:
  /// **'Every 48h'**
  String get medFreqQ48h;

  /// No description provided for @medStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get medStatusActive;

  /// No description provided for @medStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get medStatusCompleted;

  /// No description provided for @medStatusDiscontinued.
  ///
  /// In en, this message translates to:
  /// **'Discontinued'**
  String get medStatusDiscontinued;

  /// No description provided for @durationDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String durationDaysCount(int count);

  /// No description provided for @overdueCountBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} overdue'**
  String overdueCountBadge(int count);

  /// No description provided for @nextDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Next due'**
  String get nextDueLabel;

  /// No description provided for @menuTab.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuTab;

  /// No description provided for @menuSectionBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing & Invoices'**
  String get menuSectionBilling;

  /// No description provided for @menuSectionServicesAndInventory.
  ///
  /// In en, this message translates to:
  /// **'Services & Inventory'**
  String get menuSectionServicesAndInventory;

  /// No description provided for @menuSectionClinicalAndAccount.
  ///
  /// In en, this message translates to:
  /// **'Clinical & Account'**
  String get menuSectionClinicalAndAccount;

  /// No description provided for @clinicServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Services & Pricing'**
  String get clinicServicesTitle;

  /// No description provided for @addClinicService.
  ///
  /// In en, this message translates to:
  /// **'Add Service'**
  String get addClinicService;

  /// No description provided for @editClinicService.
  ///
  /// In en, this message translates to:
  /// **'Edit Service'**
  String get editClinicService;

  /// No description provided for @saveClinicService.
  ///
  /// In en, this message translates to:
  /// **'Save Service'**
  String get saveClinicService;

  /// No description provided for @clinicServiceSaved.
  ///
  /// In en, this message translates to:
  /// **'Clinic service saved successfully.'**
  String get clinicServiceSaved;

  /// No description provided for @clinicServiceArchived.
  ///
  /// In en, this message translates to:
  /// **'Clinic service archived.'**
  String get clinicServiceArchived;

  /// No description provided for @archiveClinicServiceConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive Service'**
  String get archiveClinicServiceConfirmTitle;

  /// No description provided for @archiveClinicServiceConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to archive this service? Existing invoices and care tasks will not be affected.'**
  String get archiveClinicServiceConfirmMessage;

  /// No description provided for @searchServicesHint.
  ///
  /// In en, this message translates to:
  /// **'Search by service name or code...'**
  String get searchServicesHint;

  /// No description provided for @noClinicServicesFound.
  ///
  /// In en, this message translates to:
  /// **'No clinic services found.'**
  String get noClinicServicesFound;

  /// No description provided for @serviceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Service Name'**
  String get serviceNameLabel;

  /// No description provided for @serviceCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code (Optional)'**
  String get serviceCodeLabel;

  /// No description provided for @defaultPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Price'**
  String get defaultPriceLabel;

  /// No description provided for @serviceCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get serviceCategoryLabel;

  /// No description provided for @freeIncludedLabel.
  ///
  /// In en, this message translates to:
  /// **'Free / Included'**
  String get freeIncludedLabel;

  /// No description provided for @serviceDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get serviceDescriptionLabel;

  /// No description provided for @allCategoriesFilter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCategoriesFilter;

  /// No description provided for @clinicSopsTitle.
  ///
  /// In en, this message translates to:
  /// **'Instructions & SOPs'**
  String get clinicSopsTitle;

  /// No description provided for @sopDueForReview.
  ///
  /// In en, this message translates to:
  /// **'Due for Review'**
  String get sopDueForReview;

  /// No description provided for @sopNewDocument.
  ///
  /// In en, this message translates to:
  /// **'New Document'**
  String get sopNewDocument;

  /// No description provided for @sopEditDocument.
  ///
  /// In en, this message translates to:
  /// **'Edit Document'**
  String get sopEditDocument;

  /// No description provided for @sopSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title, code, or keyword...'**
  String get sopSearchHint;

  /// No description provided for @sopTypeSops.
  ///
  /// In en, this message translates to:
  /// **'SOPs'**
  String get sopTypeSops;

  /// No description provided for @sopTypeInstructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get sopTypeInstructions;

  /// No description provided for @sopTypeInstructionBadge.
  ///
  /// In en, this message translates to:
  /// **'Instruction'**
  String get sopTypeInstructionBadge;

  /// No description provided for @sopAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All Statuses'**
  String get sopAllStatuses;

  /// No description provided for @sopStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get sopStatusActive;

  /// No description provided for @sopStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get sopStatusDraft;

  /// No description provided for @sopStatusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get sopStatusArchived;

  /// No description provided for @sopNoDocumentsFound.
  ///
  /// In en, this message translates to:
  /// **'No instructions or SOPs found.'**
  String get sopNoDocumentsFound;

  /// No description provided for @sopReviewDueBadge.
  ///
  /// In en, this message translates to:
  /// **'Review Due'**
  String get sopReviewDueBadge;

  /// No description provided for @sopAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get sopAcknowledged;

  /// No description provided for @sopPendingRead.
  ///
  /// In en, this message translates to:
  /// **'Pending Read'**
  String get sopPendingRead;

  /// No description provided for @sopAcknowledgeRead.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge Read'**
  String get sopAcknowledgeRead;

  /// No description provided for @sopAcknowledgeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Read receipt recorded.'**
  String get sopAcknowledgeSuccess;

  /// No description provided for @sopApproveAndPublish.
  ///
  /// In en, this message translates to:
  /// **'Approve & Publish'**
  String get sopApproveAndPublish;

  /// No description provided for @sopApproveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Document approved and published.'**
  String get sopApproveSuccess;

  /// No description provided for @sopArchiveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive Document?'**
  String get sopArchiveConfirmTitle;

  /// No description provided for @sopArchiveConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This will archive the document from active clinic references.'**
  String get sopArchiveConfirmMessage;

  /// No description provided for @sopExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get sopExportPdf;

  /// No description provided for @sopPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get sopPinned;

  /// No description provided for @sopEffectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Effective Date'**
  String get sopEffectiveDate;

  /// No description provided for @sopReviewDate.
  ///
  /// In en, this message translates to:
  /// **'Review Date'**
  String get sopReviewDate;

  /// No description provided for @sopResponsiblePerson.
  ///
  /// In en, this message translates to:
  /// **'Responsible Person'**
  String get sopResponsiblePerson;

  /// No description provided for @sopApprovedBy.
  ///
  /// In en, this message translates to:
  /// **'Approved By'**
  String get sopApprovedBy;

  /// No description provided for @sopInstructionDetails.
  ///
  /// In en, this message translates to:
  /// **'Instruction Details'**
  String get sopInstructionDetails;

  /// No description provided for @sopPurpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get sopPurpose;

  /// No description provided for @sopScope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get sopScope;

  /// No description provided for @sopRolesResponsibilities.
  ///
  /// In en, this message translates to:
  /// **'Roles & Responsibilities'**
  String get sopRolesResponsibilities;

  /// No description provided for @sopProcedureSteps.
  ///
  /// In en, this message translates to:
  /// **'Procedure Steps'**
  String get sopProcedureSteps;

  /// No description provided for @sopAddStep.
  ///
  /// In en, this message translates to:
  /// **'Add Step'**
  String get sopAddStep;

  /// No description provided for @sopStepPhase.
  ///
  /// In en, this message translates to:
  /// **'Step / Phase'**
  String get sopStepPhase;

  /// No description provided for @sopStepDescription.
  ///
  /// In en, this message translates to:
  /// **'Step description'**
  String get sopStepDescription;

  /// No description provided for @sopSafetyNotes.
  ///
  /// In en, this message translates to:
  /// **'Patient Safety & Risk Considerations'**
  String get sopSafetyNotes;

  /// No description provided for @sopFormsChecklists.
  ///
  /// In en, this message translates to:
  /// **'Forms & Checklists'**
  String get sopFormsChecklists;

  /// No description provided for @sopAttachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get sopAttachments;

  /// No description provided for @sopNoAttachments.
  ///
  /// In en, this message translates to:
  /// **'No attachments yet.'**
  String get sopNoAttachments;

  /// No description provided for @sopVersionHistory.
  ///
  /// In en, this message translates to:
  /// **'Version History'**
  String get sopVersionHistory;

  /// No description provided for @sopTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Document Title'**
  String get sopTitleLabel;

  /// No description provided for @sopCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code (optional)'**
  String get sopCodeLabel;

  /// No description provided for @sopStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sopStatusLabel;

  /// No description provided for @sopCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get sopCategoryLabel;

  /// No description provided for @sopTagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Keywords (comma-separated)'**
  String get sopTagsLabel;

  /// No description provided for @sopPinToTop.
  ///
  /// In en, this message translates to:
  /// **'Pin to Top'**
  String get sopPinToTop;

  /// No description provided for @sopAdvancedSections.
  ///
  /// In en, this message translates to:
  /// **'Advanced Governance Sections'**
  String get sopAdvancedSections;

  /// No description provided for @sopRegulatoryReferences.
  ///
  /// In en, this message translates to:
  /// **'Regulatory References'**
  String get sopRegulatoryReferences;

  /// No description provided for @sopRecordsDocumentation.
  ///
  /// In en, this message translates to:
  /// **'Records & Documentation'**
  String get sopRecordsDocumentation;

  /// No description provided for @sopMonitoringReview.
  ///
  /// In en, this message translates to:
  /// **'Monitoring & Review'**
  String get sopMonitoringReview;

  /// No description provided for @sopCompliance.
  ///
  /// In en, this message translates to:
  /// **'Compliance'**
  String get sopCompliance;

  /// No description provided for @sopVersioning.
  ///
  /// In en, this message translates to:
  /// **'Versioning'**
  String get sopVersioning;

  /// No description provided for @sopKeepVersion.
  ///
  /// In en, this message translates to:
  /// **'Keep current version'**
  String get sopKeepVersion;

  /// No description provided for @sopMinorBump.
  ///
  /// In en, this message translates to:
  /// **'Minor bump'**
  String get sopMinorBump;

  /// No description provided for @sopMajorBump.
  ///
  /// In en, this message translates to:
  /// **'Major bump'**
  String get sopMajorBump;

  /// No description provided for @sopChangeSummary.
  ///
  /// In en, this message translates to:
  /// **'Change Summary'**
  String get sopChangeSummary;

  /// No description provided for @galleryOption.
  ///
  /// In en, this message translates to:
  /// **'Photo from Gallery'**
  String get galleryOption;

  /// No description provided for @pdfOption.
  ///
  /// In en, this message translates to:
  /// **'PDF Document'**
  String get pdfOption;

  /// No description provided for @uploadAction.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get uploadAction;

  /// No description provided for @sopCatClinical.
  ///
  /// In en, this message translates to:
  /// **'Clinical'**
  String get sopCatClinical;

  /// No description provided for @sopCatSurgery.
  ///
  /// In en, this message translates to:
  /// **'Surgery'**
  String get sopCatSurgery;

  /// No description provided for @sopCatEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get sopCatEmergency;

  /// No description provided for @sopCatHygiene.
  ///
  /// In en, this message translates to:
  /// **'Hygiene & Sterilization'**
  String get sopCatHygiene;

  /// No description provided for @sopCatPharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get sopCatPharmacy;

  /// No description provided for @sopCatReception.
  ///
  /// In en, this message translates to:
  /// **'Reception'**
  String get sopCatReception;

  /// No description provided for @sopCatLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get sopCatLaboratory;

  /// No description provided for @sopCatAdministrative.
  ///
  /// In en, this message translates to:
  /// **'Administrative'**
  String get sopCatAdministrative;

  /// No description provided for @sopCatGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sopCatGeneral;

  /// No description provided for @sopApplicableSpecies.
  ///
  /// In en, this message translates to:
  /// **'Applicable Species (comma-separated)'**
  String get sopApplicableSpecies;

  /// No description provided for @sopAddRole.
  ///
  /// In en, this message translates to:
  /// **'Add Role'**
  String get sopAddRole;

  /// No description provided for @sopRoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Role / Title'**
  String get sopRoleTitle;

  /// No description provided for @sopRoleResponsibility.
  ///
  /// In en, this message translates to:
  /// **'Responsibilities'**
  String get sopRoleResponsibility;

  /// No description provided for @sopStaffAcknowledgements.
  ///
  /// In en, this message translates to:
  /// **'Staff Acknowledgements'**
  String get sopStaffAcknowledgements;

  /// No description provided for @sopNoAcknowledgementsYet.
  ///
  /// In en, this message translates to:
  /// **'No staff acknowledgements recorded yet.'**
  String get sopNoAcknowledgementsYet;

  /// No description provided for @sopExpirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration Date'**
  String get sopExpirationDate;

  /// No description provided for @sopAddChecklistItem.
  ///
  /// In en, this message translates to:
  /// **'Add Checklist Item'**
  String get sopAddChecklistItem;

  /// No description provided for @sopChecklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Form / Checklist'**
  String get sopChecklistTitle;

  /// No description provided for @sopChecklistNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get sopChecklistNotes;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
