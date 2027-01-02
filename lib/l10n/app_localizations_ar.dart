// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مدير العيادة البيطرية';

  @override
  String get triageBoard => 'لوحة فرز الحالات';

  @override
  String get patients => 'سجل المرضى';

  @override
  String get clinicalCases => 'الحالات الطبية';

  @override
  String get pharmacy => 'الصيدلية والمخزون';

  @override
  String get settings => 'الإعدادات';

  @override
  String get createNewCase => 'إنشاء حالة جديدة';

  @override
  String get startNewVisit => 'بدء زيارة جديدة';

  @override
  String get recordSoapExam => 'تسجيل الفحص السريري (SOAP)';

  @override
  String get appendAddendum => 'إضافة ملحق للملف';

  @override
  String get signAndLock => 'توقيع وإقفال الزيارة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get confirm => 'تأكيد';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get appLanguage => 'لغة التطبيق';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get routine => 'عادية';

  @override
  String get urgent => 'عاجلة';

  @override
  String get critical => 'حرجة / طوارئ';

  @override
  String get criticalPriority => 'حرجة';

  @override
  String get urgentPriority => 'عاجلة';

  @override
  String get routinePriority => 'عادية';

  @override
  String get stable => 'مستقرة';

  @override
  String get observation => 'تحت الملاحظة';

  @override
  String get open => 'مفتوحة';

  @override
  String get closed => 'مغلقة';

  @override
  String get signed => 'موقعة ومقفلة';

  @override
  String get patientName => 'اسم الحيوان';

  @override
  String get species => 'الفصيلة';

  @override
  String get breed => 'السلالة';

  @override
  String get gender => 'النوع';

  @override
  String get age => 'العمر';

  @override
  String get weight => 'الوزن';

  @override
  String get microchip => 'الشريحة الإلكترونية';

  @override
  String get owner => 'المربي / المالك';

  @override
  String get phone => 'الهاتف';

  @override
  String get allergies => 'الحساسية';

  @override
  String get temperature => 'درجة الحرارة';

  @override
  String get heartRate => 'معدل ضربات القلب';

  @override
  String get respiratoryRate => 'معدل التنفس';

  @override
  String get mucousMembrane => 'الأغشية المخاطية';

  @override
  String get subjective => 'الفحص الذاتي (الشكوى والتاريخ المرضي)';

  @override
  String get objective => 'الفحص الموضوعي (الملاحظات السريرية)';

  @override
  String get assessment => 'التقييم والتشخيص';

  @override
  String get plan => 'خطة العلاج والأدوية';

  @override
  String get offlineMode => 'وضع عدم الاتصال';

  @override
  String get syncing => 'جارٍ المزامنة...';

  @override
  String get allChangesSynced => 'تمت مزامنة كافة التغييرات';

  @override
  String get syncFailed => 'فشلت المزامنة';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get medicalDisclaimer => 'إخلاء المسؤولية الطبية والقانونية';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get all => 'الكل';

  @override
  String get search => 'بحث';

  @override
  String get syncNow => 'مزامنة مع السحابة';

  @override
  String get syncingData => 'جارٍ مزامنة الحالات وسجلات المرضى...';

  @override
  String get triageCases => 'الحالات الطبية';

  @override
  String get practitionerProfile => 'الملف المهني للطبيب';

  @override
  String get newPatient => 'مريض جديد';

  @override
  String get patientsDirectory => 'المرضى والعملاء';

  @override
  String get activePatients => 'المرضى النشطون';

  @override
  String get offlineAnimalRegistry => 'سجل الحيوانات أوفلاين أولاً';

  @override
  String get searchPatientsHint => 'ابحث بالاسم، الشريحة، الرقم، السلالة...';

  @override
  String get noPatientsFound => 'لم يتم العثور على مرضى';

  @override
  String get noPatientsFoundDesc =>
      'لا توجد سجلات حيوانات تطابق معايير البحث الحالية.';

  @override
  String get noCasesFound => 'لا توجد حالات';

  @override
  String get noCasesFoundDesc =>
      'لا توجد حالات سريرية مسجلة لهذه الأولوية حالياً.';

  @override
  String get canine => 'كلاب';

  @override
  String get feline => 'قطط';

  @override
  String get equine => 'خيول';

  @override
  String get bovine => 'أبقار';

  @override
  String get ovine => 'أغنام';

  @override
  String get caprine => 'ماعز';

  @override
  String get avian => 'طيور';

  @override
  String get otherSpecies => 'أخرى';

  @override
  String get maleNeutered => 'ذكر (مخصي)';

  @override
  String get maleIntact => 'ذكر (غير مخصي)';

  @override
  String get femaleSpayed => 'أنثى (معقمة)';

  @override
  String get femaleIntact => 'أنثى (غير معقمة)';

  @override
  String get unknownGender => 'غير محدد';

  @override
  String get editPatientProfile => 'تعديل ملف المريض';

  @override
  String get registerPatient => 'تسجيل مريض جديد';

  @override
  String get patientIdentity => 'بيانات وهوية المريض';

  @override
  String get patientNameOrTag => 'اسم الحيوان / رقم الأذن';

  @override
  String get patientNameHint => 'مثال: بيلا أو TAG-104';

  @override
  String get pleaseEnterPatientName => 'يرجى إدخال اسم الحيوان أو رقم الأذن';

  @override
  String get patientNameTooLong => 'لا يمكن أن يتجاوز اسم المريض 100 حرف';

  @override
  String get breedHint => 'مثال: جيرمان شيبرد، هولشتاين، بلدي';

  @override
  String get breedTooLong => 'لا يمكن أن تتجاوز السلالة 100 حرف';

  @override
  String get genderAndReproductiveStatus => 'النوع والحالة التناسلية';

  @override
  String get ageYears => 'العمر (بالسنوات)';

  @override
  String get ageHint => 'مثال: 3';

  @override
  String get enterValidAge => 'أدخل عمراً صحيحاً (0-150)';

  @override
  String get weightKg => 'الوزن (كجم)';

  @override
  String get weightHint => 'مثال: 12.5';

  @override
  String get enterValidWeight => 'أدخل وزناً صحيحاً بالكيلوجرام';

  @override
  String get ageIsEstimated => 'العمر تقديري / تقريبي';

  @override
  String get identificationAndMedical => 'التعريف والبيانات الطبية';

  @override
  String get rfidMicrochip => 'رقم الشريحة الإلكترونية (RFID)';

  @override
  String get rfidMicrochipHint => 'رقم الشريحة المكون من 15 رقماً ISO';

  @override
  String get microchipTooLong => 'لا يمكن أن يتجاوز رقم الشريحة 32 حرفاً';

  @override
  String get visualEarTagId => 'رقم القرط / بطاقة الأذن';

  @override
  String get visualEarTagHint => 'مثال: TAG-402';

  @override
  String get earTagTooLong => 'لا يمكن أن يتجاوز رقم القرط 64 حرفاً';

  @override
  String get knownDrugAllergies => 'الحساسية الدوائية المعروفة';

  @override
  String get knownDrugAllergiesHint =>
      'افصل بينها بفاصلة: بنسلين، مضادات التهاب';

  @override
  String get clinicalNotesInternal => 'ملاحظات سريرية (داخلية)';

  @override
  String get clinicalNotesHint => 'ملاحظات سريرية سرية، سلوك الحيوان...';

  @override
  String get medicalHistory => 'التاريخ المرضي والخلفية السريرية';

  @override
  String get medicalHistoryHint => 'عمليات سابقة، أمراض مزمنة، تطعيمات...';

  @override
  String get ownerClientDetails => 'بيانات المربي / المالك';

  @override
  String get clientFullName => 'اسم المالك / جهة الاتصال *';

  @override
  String get clientNameHint => 'مثال: أحمد محمد';

  @override
  String get pleaseEnterClientName => 'يرجى إدخال اسم المربي';

  @override
  String get clientNameTooLong => 'لا يمكن أن يتجاوز اسم العميل 100 حرف';

  @override
  String get primaryPhone => 'رقم الهاتف الأساسي';

  @override
  String get primaryPhoneHint => 'مثال: 0501234567';

  @override
  String get pleaseEnterPhone => 'يرجى إدخال رقم هاتف التواصل';

  @override
  String get clientAddress => 'العنوان الفعلي / موقع المزرعة';

  @override
  String get clientAddressHint => 'مثال: الحظيرة 4، المزرعة الشمالية';

  @override
  String get savePatientAndSync => 'حفظ المريض ومزامنة البيانات';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get updatePatientProfile => 'حفظ التغييرات';

  @override
  String get reviewHighlightedFields => 'يرجى مراجعة الحقول المحددة قبل الحفظ.';

  @override
  String get patientSavedSuccess => 'تم تسجيل المريض بنجاح!';

  @override
  String get patientUpdatedSuccess => 'تم تحديث بيانات المريض بنجاح!';

  @override
  String get patientDetails => 'تفاصيل المريض';

  @override
  String get demographicsAndOwner => 'البيانات والمالك';

  @override
  String get detailsAndOwner => 'البيانات والمالك';

  @override
  String get vitalStats => 'المؤشرات الحيوية';

  @override
  String get deletePatient => 'حذف المريض';

  @override
  String get deletePatientConfirm =>
      'هل أنت متأكد من رغبتك في حذف هذا المريض؟ سيتم الاحتفاظ بالسجل الطبي محلياً وستتم المزامنة مع الخادم.';

  @override
  String get noCasesRecordedYet => 'لا توجد حالات سريرية مسجلة بعد';

  @override
  String get startEncounter => 'بدء كشف طبي';

  @override
  String get allergiesAlert => 'تنبيه: حساسية عالية الخطورة';

  @override
  String get noKnownAllergies => 'لا توجد حساسية دوائية مسجلة.';

  @override
  String get clientContact => 'معلومات المربي';

  @override
  String get address => 'العنوان';

  @override
  String get historyAndBackground => 'التاريخ المرضي والفحوصات السابقة';

  @override
  String get internalNotes => 'الملاحظات السريرية الداخلية';

  @override
  String get searchCasesHint => 'ابحث في الحالات، الشكاوى، المرضى...';

  @override
  String get activeCases => 'الحالات النشطة';

  @override
  String get caseDetails => 'تفاصيل الحالة الطبية';

  @override
  String get visitsTimeline => 'الجدول الزمني للزيارات';

  @override
  String get chiefComplaint => 'الشكوى الرئيسية';

  @override
  String get provisionalDiagnosis => 'التشخيص المبدئي';

  @override
  String get finalDiagnosis => 'التشخيص النهائي';

  @override
  String get triagePriority => 'أولوية الفرز السريري';

  @override
  String get status => 'الحالة';

  @override
  String get editDiagnoses => 'تعديل التشخيص';

  @override
  String get closeCase => 'إغلاق الحالة';

  @override
  String get reopenCase => 'إعادة فتح الحالة';

  @override
  String get caseClosedNotice => 'تم إغلاق الحالة بنجاح.';

  @override
  String get caseReopenedNotice => 'تم إعادة فتح الحالة.';

  @override
  String get visitDetails => 'تفاصيل الزيارة';

  @override
  String get soapClinicalNotes => 'الملاحظات السريرية (SOAP)';

  @override
  String get administeredMedications => 'الأدوية المعطاة';

  @override
  String get diagnosticMedia => 'الصور والأشعة التشخيصية';

  @override
  String get administerMedication => 'إعطاء جرعة علاجية';

  @override
  String get uploadDiagnosticMedia => 'رفع وسائط تشخيصية';

  @override
  String get noSoapNotesRecorded => 'لم يتم تسجيل فحص SOAP لهذه الزيارة بعد.';

  @override
  String get noMedicationsAdministered => 'لم يتم إعطاء أي أدوية بعد.';

  @override
  String get noMediaAttached => 'لا توجد صور تشخيصية مرفقة بعد.';

  @override
  String get signVisitNotice =>
      'بمجرد التوقيع والإقفال، تصبح نتائج الفحص السريري وثيقة قانونية غير قابلة للتعديل.';

  @override
  String get signInToClinic => 'تسجيل الدخول إلى العيادة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get rememberMe => 'تذكرني';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get clinicalSecurityNotice =>
      'نظام بيطري مؤسسي مؤمن. تخضع جميع الإدخالات السريرية لتوثيق رقمي وتشفير كامل.';

  @override
  String get staffDirectory => 'دليل الكادر الطبي والإداري';

  @override
  String get addStaffMember => 'إضافة عضو كادر';

  @override
  String get roleDoctor => 'طبيب بيطري';

  @override
  String get roleTechnician => 'مساعد / فني بيطري';

  @override
  String get roleAdmin => 'مدير العيادة';

  @override
  String get roleReceptionist => 'موظف استقبال';

  @override
  String get manageClinicStaff => 'إدارة كادر العيادة';

  @override
  String get practitionerNotFound => 'لم يتم العثور على الملف المهني';

  @override
  String get practitionerNotFoundDesc =>
      'تعذر تحميل بيانات الاعتماد المطلوبة للكادر.';

  @override
  String get activeStaff => 'كادر نشط';

  @override
  String get suspended => 'موقوف';

  @override
  String get clinicalPractice => 'العيادة الطبية';

  @override
  String get assignedPractice => 'العيادة المحددة';

  @override
  String get switchClinicalPractice => 'تبديل العيادة الطبية';

  @override
  String get onDutyAvailability => 'حالة التواجد في النوبة';

  @override
  String get availableForTriage => 'متاح للاستشارات والفرز السريري';

  @override
  String get unavailableForTriage => 'خارج النوبة / لا يستقبل حالات جديدة';

  @override
  String get clinicalWorkload => 'عبء العمل السريري';

  @override
  String get activeCasesCount => 'الحالات النشطة';

  @override
  String get deaWitness => 'شاهد أدوية خاضعة للرقابة';

  @override
  String get authorized => 'مصرح له';

  @override
  String get notApplicable => 'غير متوفر';

  @override
  String get credentialsAndLicensure => 'الاعتمادات والتراخيص المهنية';

  @override
  String get licenseNumber => 'رقم الترخيص المهني';

  @override
  String get notOnFile => 'غير مسجل';

  @override
  String get deaRegistration => 'رقم تسجيل الرقابة الدوائية (DEA)';

  @override
  String get clinicEmail => 'البريد الإلكتروني للعيادة';

  @override
  String get directPhone => 'الهاتف المباشر';

  @override
  String get biographyAndExperience => 'السيرة المهنية والخبرات';

  @override
  String get clinicalAuthorizations => 'الصلاحيات السريرية';

  @override
  String get prescribeRx => 'وصف الأدوية';

  @override
  String get controlledSubstances => 'أدوية خاضعة للرقابة';

  @override
  String get surgeryClearance => 'إجراء العمليات الجراحية';

  @override
  String get staffManagement => 'إدارة الكادر';

  @override
  String get billingAndInvoicing => 'الفواتير والحسابات';

  @override
  String get ownerDashboard => 'لوحة تحكم المالك';

  @override
  String get legalAndPrivacy => 'الشؤون القانونية والخصوصية';

  @override
  String get medicalAndLegalDisclaimer => 'إخلاء المسؤولية الطبية والقانونية';

  @override
  String get medicalDisclaimerNotice =>
      'إشعار الامتثال التنظيمي البيطري والإرشادي';

  @override
  String get deletePractitionerAccount => 'حذف حساب الطبيب نهائياً';

  @override
  String get deleteAccountNotice => 'حذف بيانات الدخول والسجلات نهائياً';

  @override
  String get manageClinicStaffDirectory => 'إدارة دليل كادر العيادة';

  @override
  String get clinicStaffDirectory => 'دليل كادر العيادة';

  @override
  String get searchStaffHint => 'ابحث بالاسم، الدور، البريد، أو التخصص...';

  @override
  String get allRoles => 'كافة الأدوار';

  @override
  String get allStaff => 'كافة الكادر';

  @override
  String get roleVeterinarian => 'الأطباء البيطريون';

  @override
  String get headVets => 'كبار الأطباء';

  @override
  String get fieldVets => 'أطباء الميدان';

  @override
  String get vetTechs => 'الفنيون البيطريون';

  @override
  String get assistants => 'المساعدون';

  @override
  String get receptionists => 'موظفو الاستقبال';

  @override
  String get roleTech => 'فني';

  @override
  String get roleReceptionistShort => 'استقبال';

  @override
  String get roleAdminShort => 'إدارة';

  @override
  String get roleIntern => 'متدرب';

  @override
  String get noStaffFound => 'لم يتم العثور على أعضاء كادر';

  @override
  String get registerNewStaff => 'تسجيل فرد كادر جديد';

  @override
  String get editStaffMember => 'تعديل بيانات الكادر';

  @override
  String get fullName => 'الاسم بالكامل';

  @override
  String get witnessPin => 'رمز PIN للمصادقة (4 أرقام)';

  @override
  String get jobTitle => 'المسمى الوظيفي';

  @override
  String get specialty => 'التخصص الدقيق';

  @override
  String get saveStaffMember => 'حفظ بيانات الكادر';

  @override
  String get registerStaff => 'تسجيل العضو';

  @override
  String get deleteStaffConfirm =>
      'هل أنت متأكد من رغبتك في حذف هذا العضو من الكادر؟';

  @override
  String get triageSeverityLevel => 'مستوى فرز الحالة';

  @override
  String get encounterStatus => 'حالة الكشف';

  @override
  String get openStatus => 'مفتوحة';

  @override
  String get inProgressStatus => 'قيد المتابعة';

  @override
  String get underObservationStatus => 'تحت الملاحظة';

  @override
  String get closedStatus => 'مغلقة';

  @override
  String get clinicalVisitsAndEncounters => 'الزيارات والكشوفات السريرية';

  @override
  String get noVisitsRecordedYet => 'لا توجد زيارات مسجلة بعد';

  @override
  String get noVisitsRecordedDesc =>
      'اضغط أدناه لبدء أول كشف سريري لتسجيل فحص SOAP والصور التشخيصية والجرعات العلاجية.';

  @override
  String get openInitialConsultation => 'بدء كشف الاستشارة الأولي';

  @override
  String get editChiefComplaint => 'تعديل الشكوى الرئيسية';

  @override
  String get enterChiefComplaintHint => 'أدخل الشكوى الرئيسية...';

  @override
  String get diagnosesAndHypotheses => 'التشخيص والفرضيات السريرية';

  @override
  String get updateDiagnoses => 'تحديث التشخيص';

  @override
  String get noneEstablishedYet => 'لم يتم التحديد بعد';

  @override
  String get pendingInvestigation => 'قيد الفحص المخبري / الاستجابة';

  @override
  String get editVisit => 'تعديل الزيارة';

  @override
  String get editVisitDetails => 'تعديل تفاصيل الزيارة';

  @override
  String get visitTitle => 'عنوان الزيارة';

  @override
  String get visitType => 'نوع الزيارة';

  @override
  String get consultation => 'استشارة أولية';

  @override
  String get followUp => 'متابعة دورية';

  @override
  String get emergency => 'طوارئ';

  @override
  String get surgeryRecheck => 'متابعة بعد الجراحة';

  @override
  String get routineCheckup => 'فحص عام روتيني';

  @override
  String get locked => 'مقفل';

  @override
  String get active => 'نشط';

  @override
  String get activeBadge => 'نشط';

  @override
  String get encounterDate => 'تاريخ الكشف';

  @override
  String get attendingClinician => 'الطبيب المعالج';

  @override
  String get signedAndFinalized => 'تم التوقيع والاعتماد';

  @override
  String get editSoapExam => 'تعديل الفحص السريري (SOAP)';

  @override
  String get administerDose => 'إعطاء جرعة';

  @override
  String get signAndLockVisit => 'توقيع وإقفال سجل الزيارة';

  @override
  String get soapPhysicalExam => 'الفحص السريري الشامل (SOAP)';

  @override
  String get noSoapExamRecordedYet => 'لم يتم تسجيل فحص SOAP بعد';

  @override
  String get noSoapExamDesc =>
      'اضغط على \"تسجيل الفحص السريري\" أعلاه لتدوين العلامات الحيوية والملاحظات والتشخيص وخطة العلاج.';

  @override
  String get immutableAddenda => 'الملاحق السريرية الثابتة';

  @override
  String get noAddendaSigned => 'لا توجد ملاحق مضافة لهذا السجل الموقع.';

  @override
  String get addendaCanBeAppendedOnceSigned =>
      'يمكن إضافة الملاحق فور اعتماد السجل وتوقيعه.';

  @override
  String get startNewVisitEncounter => 'بدء كشف زيارة جديدة';

  @override
  String get encounterType => 'نوع الكشف';

  @override
  String get visitTitleOrPurpose => 'عنوان الزيارة / الغرض';

  @override
  String get beginVisitEncounter => 'بدء الزيارة';

  @override
  String get pleaseEnterVisitTitle => 'يرجى إدخال عنوان الزيارة';

  @override
  String get pleaseEnterVetName => 'يرجى إدخال اسم الطبيب المعالج';

  @override
  String get saveAndSignSoapNote => 'حفظ وتوقيع فحص SOAP';

  @override
  String get prescribeMedication => 'وصف دواء / خطة علاجية';

  @override
  String get selectMedicine => 'اختر الدواء';

  @override
  String get additionalClinicalOrders => 'تعليمات وأوامر سريرية إضافية';

  @override
  String get appendClinicalAddendum => 'إضافة ملحق سريري';

  @override
  String get immutableMedicalRecord => 'سجل طبي غير قابل للتعديل';

  @override
  String get addendaNotice =>
      'الملاحق السريرية للإضافة فقط؛ بمجرد الاعتماد والتوقيع لا يمكن حذفها أو تعديلها قانونياً.';

  @override
  String get signingVeterinarian => 'الطبيب الموقع';

  @override
  String get addendumObservations => 'ملاحظات الملحق السريري';

  @override
  String get certifyAddendum =>
      'أقر بأن هذا الملحق دقيق طبياً ويمثل توثيقاً سريرياً قانونياً.';

  @override
  String get signAndCommitAddendum => 'توقيع واعتماد الملحق';

  @override
  String get administerMedicationImmediate => 'إعطاء دواء';

  @override
  String get immediateDoseAndStock => 'كشف الحالة • جرعة فورية وخصم من المخزون';

  @override
  String get dosageQuantity => 'كمية الجرعة';

  @override
  String get routeOfAdministration => 'طريقة الإعطاء';

  @override
  String get controlledSubstanceWitnessNotice =>
      'دواء خاضع للرقابة: يلزم تأكيد رمز PIN للشاهد المعتمد.';

  @override
  String get confirmAndAdministerDose => 'تأكيد وإعطاء الجرعة';

  @override
  String get professionalVeterinaryOnly => 'للاستخدام البيطري المهني فقط';

  @override
  String get professionalVeterinaryDesc =>
      'تم تصميم تطبيق VetManager حصرياً للأطباء البيطريين المرخصين والفنيين المعتمدين والكادر السريري المصرح له. وهو منصة لإدارة العيادات والتوثيق الطبي ولا يُقصد به الاستخدام الذاتي من قبل المربين أو غير المتخصصين.';

  @override
  String get auxiliaryDecisionSupport =>
      'أدوات دعم القرار والتقدير السريري المستقل';

  @override
  String get auxiliaryDecisionDesc =>
      'تعتبر كافة الحاسبات ومؤشرات الفرز وفلاتر الأشعة والقوالب السريرية في هذا التطبيق أدوات مساعدة لدعم القرار، ولا تحل بأي حال محل الحكم السريري المهني المستقل أو الفحص الطبي الشامل أو التحاليل المخبرية.';

  @override
  String get dosageResponsibility => 'حساب الجرعات والمسؤولية الدوائية';

  @override
  String get dosageResponsibilityDesc =>
      'قبل إعطاء أي دواء أو مخدر أو محاليل أو مواد خاضعة للرقابة، يقع على عاتق الطبيب البيطري المعالج وحده التحقق من وزن المريض وتركيز الدواء ومعدل الجرعة وموانع الاستعمال. لا تعتمد حصراً على الحسابات البرمجية.';

  @override
  String get emergenciesNotice => 'حالات الطوارئ الحرجة والمهددة للحياة';

  @override
  String get emergenciesDesc =>
      'في حالات الطوارئ المهددة للحياة، تحظى الإسعافات وتثبيت حالة المريض والإنعاش بأولوية قصوى على التوثيق الإلكتروني. قم بتسجيل البيانات بعد استقرار العلامات الحيوية للحيوان.';

  @override
  String get recordRetentionCompliance =>
      'حفظ السجلات الطبية والامتثال القانوني';

  @override
  String get recordRetentionDesc =>
      'الملاحظات السريرية والملاحق والموافقات وسجلات حركة الصيدلية في VetManager غير قابلة للتغيير وتقتصر على الإضافة، تلبية للمتطلبات القانونية والتنظيمية لحفظ السجلات البيطرية.';

  @override
  String get iAcknowledgeAndUnderstand => 'أقر وأوافق على ما ورد';

  @override
  String get confirmDeletion => 'تأكيد الحذف';

  @override
  String get confirmDeletionMessage =>
      'هل أنت متأكد تماماً من رغبتك في حذف حساب الطبيب نهائياً؟ سيتم إنهاء كافة الجلسات النشطة فوراً.';

  @override
  String get permanentlyDelete => 'حذف الحساب نهائياً';

  @override
  String get accountDeletedSuccess => 'تم حذف حساب الطبيب بنجاح.';

  @override
  String get deleteAccountWarningTitle => 'إجراء لا يمكن التراجع عنه';

  @override
  String get deleteAccountWarningDesc =>
      'حذف حساب الطبيب سيؤدي لإلغاء وصولك نهائياً وإنهاء جلساتك وحذف بياناتك. السجلات الطبية السريرية المعتمدة ستبقى محفوظة تلبية للمتطلبات القانونية.';

  @override
  String get deleteAccountCheckbox =>
      'أدرك أن هذا الإجراء نهائي ولا يمكن التراجع عنه بأي حال.';

  @override
  String get deleteAccountPasswordPrompt =>
      'أدخل كلمة المرور الحالية لتأكيد الحذف:';

  @override
  String get camel => 'إبل';

  @override
  String get addSpecies => 'إضافة نوع';

  @override
  String get newSpecies => 'نوع جديد';

  @override
  String get enterSpeciesName => 'أدخل اسم النوع الحيواني';

  @override
  String get speciesNameHint => 'مثال: إبل، صقر، أرنب...';

  @override
  String get speciesAddedSuccessfully => 'تمت إضافة النوع الحيواني بنجاح';

  @override
  String get exportVisitPdf => 'تصدير تقرير الزيارة PDF';

  @override
  String get exportCasePdf => 'تصدير ملف الحالة PDF';

  @override
  String get generatingPdf => 'جاري إنشاء ملف PDF...';

  @override
  String get pdfExportNoConnection =>
      'الاتصال بالإنترنت مطلوب لإنشاء تقرير PDF';

  @override
  String get pdfExportNotSynced =>
      'يرجى مزامنة هذا السجل مع الخادم قبل تصدير ملف PDF';

  @override
  String get pdfExportFailedGeneric =>
      'تعذر إنشاء تقرير PDF. يرجى المحاولة مرة أخرى.';

  @override
  String get pdfExportUnavailable => 'خدمة تصدير PDF غير متوفرة حالياً';

  @override
  String get selectInventoryMedication => 'يرجى اختيار دواء من مخزن العيادة';

  @override
  String get searchInventoryMedicationHint =>
      'ابحث في مخزن العيادة بالاسم أو الكود...';

  @override
  String get noInventoryProductsSynced =>
      'لا توجد أدوية في المخزن بعد. قم بالمزامنة أو أضف منتجات من بوابة الويب.';

  @override
  String stockAvailableLabel(String qty, String unit) {
    return 'المتوفر: $qty $unit';
  }

  @override
  String get attendingVeterinarian => 'الطبيب البيطري المسؤول';

  @override
  String get assignAttendingDoctor => 'تعيين الطبيب المسؤول...';

  @override
  String get searchDoctorHint => 'ابحث عن طبيب بالاسم أو الدور...';

  @override
  String get autoAssignToMe => 'تعيين تلقائي لي';

  @override
  String get noMatchingDoctors => 'لا يوجد أطباء مطابقون للبحث.';

  @override
  String get reassignDoctor => 'تغيير الطبيب المسؤول';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get noNotificationsYet => 'لا توجد إشعارات بعد';

  @override
  String get noNotificationsSubtitle =>
      'ستظهر هنا تنبيهات إسناد الحالات، المخزون، وحالة المزامنة.';

  @override
  String get lowStockAlertThreshold => 'حد تنبيه انخفاض المخزون';

  @override
  String get lowStockThresholdHint =>
      'الحد الأدنى بالوحدة الأساسية (مل، جم، قطعة) قبل التنبيه. أدخل 0 للتعطيل.';

  @override
  String get lowStockDisabled => 'معطّل';

  @override
  String get lowStockThresholdUpdated => 'تم تحديث حد تنبيه انخفاض المخزون';

  @override
  String get lowStockThresholdInvalid => 'يرجى إدخال رقم صحيح (0 أو أكبر)';

  @override
  String get viewAction => 'عرض';

  @override
  String get syncRejectionDetails => 'تفاصيل رفض المزامنة';

  @override
  String get inventoryAlertDetails => 'تفاصيل تنبيه المخزون';

  @override
  String get batchExpiryDetails => 'تفاصيل قرب انتهاء الصلاحية';

  @override
  String get remainingStockLabel => 'الرصيد المتبقي';

  @override
  String get thresholdLabel => 'حد التنبيه';

  @override
  String get batchNumberLabel => 'رقم التشغيلة';

  @override
  String get expirationDateLabel => 'تاريخ الانتهاء';

  @override
  String get reasonLabel => 'السبب';

  @override
  String get targetRecordLabel => 'السجل';

  @override
  String get fullCaseFlowsheet => 'ملف التطور الشامل';

  @override
  String get shareOrDownloadPdf => 'مشاركة / تحميل PDF';

  @override
  String get vitalsFlowsheet => 'جدول تطور القياسات';

  @override
  String get medicationsAndDosesLog => 'سجل الأدوية والجرعات';

  @override
  String get visualProgressGallery => 'معرض التطور البصري';

  @override
  String get chronologicalVisitsTimeline => 'السجل الزمني للزيارات';

  @override
  String get vitalMetricLabel => 'القياس الحيوي';

  @override
  String get temperatureCelsiusLabel => 'الحرارة (°C)';

  @override
  String get heartRateBpmLabel => 'معدل القلب (bpm)';

  @override
  String get respiratoryRateBpmLabel => 'معدل التنفس (rpm)';

  @override
  String get bodyConditionScoreLabel => 'تقييم الجسم';

  @override
  String get painScoreLabel => 'درجة الألم';

  @override
  String get noVitalsRecorded =>
      'لا توجد زيارات أو قياسات مسجلة لهذه الحالة بعد.';

  @override
  String get noMedicationsRecorded => 'لم يتم صرف أدوية لهذه الحالة بعد.';

  @override
  String get noMediaRecorded => 'لا توجد صور تشخيصية مسجلة لهذه الحالة بعد.';

  @override
  String get noVisitsRecorded => 'لا توجد زيارات مسجلة لهذه الحالة بعد.';

  @override
  String get signedLabel => 'موقعة';

  @override
  String get offlineModeBadge => 'يعمل أوفلاين';

  @override
  String get generalCaseCheck => 'فحص عام للحالة';

  @override
  String get visitTypeOutpatient => 'عيادة خارجية';

  @override
  String get visitTypeInpatient => 'إقامة داخلية';

  @override
  String get visitTypeFollowUp => 'متابعة';

  @override
  String get visitTypeConsultation => 'استشارة';

  @override
  String get visitTypeEmergency => 'طوارئ';

  @override
  String get visitTypeSurgery => 'جراحة';

  @override
  String get visitTypeFieldFarm => 'زيارة مزرعة ميدانية';

  @override
  String get careSettingInpatient => 'إقامة داخلية';

  @override
  String get careSettingOutpatient => 'عيادة خارجية';

  @override
  String get careSettingFieldFarm => 'رعاية مزرعة';

  @override
  String get crtSecondsLabel => 'زمن امتلاء الشعيرات (ث)';

  @override
  String get mucousMembraneLabel => 'الأغشية المخاطية';

  @override
  String get generalAttitudeLabel => 'الحالة العامة';

  @override
  String get appetiteLabel => 'الشهية';

  @override
  String get equineSpecializedExam =>
      'فحص الخيول المتخصص (المغص، التنفس والعرج)';

  @override
  String get respiratoryCheckLabel => 'فحص التنفس';

  @override
  String get gutSoundsLabel => 'أصوات الأمعاء';

  @override
  String get digestiveDisorderLabel => 'اضطرابات الهضم';

  @override
  String get gutCommentLabel => 'ملاحظات البطن والأمعاء';

  @override
  String get movementLabel => 'الحركة والمشي';

  @override
  String get degreeOfLamenessLabel => 'درجة العرج (AAEP)';

  @override
  String get lameOnLabel => 'الطرف المصاب';

  @override
  String get digitalPulseLabel => 'النبض الرقمي للحافر';

  @override
  String get lamenessCommentLabel => 'ملاحظات العرج';

  @override
  String get historySubjectiveLabel => 'التاريخ المرضي (S)';

  @override
  String get notesObjectiveLabel => 'ملاحظات الفحص (O)';

  @override
  String get diagnosisAssessmentLabel => 'التشخيص (A)';

  @override
  String get treatmentPlanLabel => 'خطة العلاج (P)';

  @override
  String get examPinkMoist => 'وردية ورطبة';

  @override
  String get examPale => 'شاحبة';

  @override
  String get examCongested => 'محتقنة / حمراء';

  @override
  String get examToxicLine => 'خط سمّي';

  @override
  String get examIcteric => 'صفراء';

  @override
  String get examCyanotic => 'زرقاء';

  @override
  String get examBar => 'نشيط ومنتبه (BAR)';

  @override
  String get examQar => 'هادئ ومستجيب (QAR)';

  @override
  String get examDepressed => 'خامل / مكتئب';

  @override
  String get examObtunded => 'فاقد للانتباه';

  @override
  String get examAnxious => 'قلق / أعراض مغص';

  @override
  String get examNormal => 'طبيعي';

  @override
  String get examReduced => 'منخفض';

  @override
  String get examAnorexic => 'ممتنع عن الأكل';

  @override
  String get reproductive => 'التناسليات';

  @override
  String get reproductiveCases => 'حالات التناسليات';

  @override
  String get newReproductiveCase => 'حالة تناسليات جديدة';

  @override
  String get editReproductiveCase => 'تعديل حالة التناسليات';

  @override
  String get reproductiveVisit => 'زيارة تناسليات';

  @override
  String get firstVisitMain => 'الزيارة الأولى (الرئيسية)';

  @override
  String get addVisit => 'إضافة زيارة';

  @override
  String get reproCycleType => 'نوع الدورة';

  @override
  String get reproCycleBreedingTracking => 'متابعة التبويض والتلقيح';

  @override
  String get reproCyclePregnancyCheck => 'فحص الحمل / العشار';

  @override
  String get reproCyclePostpartumInfertility =>
      'ما بعد الولادة / مشاكل الخصوبة';

  @override
  String get reproCycleEmbryoTransfer => 'نقل الأجنة';

  @override
  String get reproStatus => 'الحالة';

  @override
  String get reproStatusMonitoring => 'تحت المتابعة';

  @override
  String get reproStatusInseminated => 'تم التلقيح';

  @override
  String get reproStatusPregnant => 'حامل / عشار';

  @override
  String get reproNonPregnant => 'غير حامل / فاضية';

  @override
  String get reproStatusEmpty => 'فاضية';

  @override
  String get reproStatusDelivered => 'تمت الولادة';

  @override
  String get reproStatusClosed => 'مغلقة';

  @override
  String get reproStatusCancelled => 'ملغاة';

  @override
  String get reproBreedingMethod => 'طريقة التلقيح';

  @override
  String get reproMethodNatural => 'طبيعي';

  @override
  String get reproMethodFreshAi => 'تلقيح صناعي طازج';

  @override
  String get reproMethodCooledAi => 'تلقيح صناعي مبرد';

  @override
  String get reproMethodFrozenAi => 'تلقيح صناعي مجمد';

  @override
  String get reproSireLabel => 'الفحل / الذكر';

  @override
  String get reproInseminationDate => 'تاريخ التلقيح';

  @override
  String get reproExpectedDeliveryDate => 'تاريخ الولادة المتوقع';

  @override
  String get reproRightOvary => 'المبيض الأيمن';

  @override
  String get reproLeftOvary => 'المبيض الأيسر';

  @override
  String get reproUterineEdema => 'وذمة الرحم';

  @override
  String get reproHyperEdema => 'وذمة مفرطة';

  @override
  String get reproCervix => 'عنق الرحم';

  @override
  String get reproCervixClosed => 'مغلق';

  @override
  String get reproCervixSemiClosed => 'شبه مغلق';

  @override
  String get reproCervixOpen => 'مفتوح';

  @override
  String get reproCervixSemiOpen => 'شبه مفتوح';

  @override
  String get reproCervixRigid => 'متيبس / صلب';

  @override
  String get reproCervixRelaxed => 'مرتخٍ';

  @override
  String get reproUterineTone => 'قوام / توتر الرحم';

  @override
  String get reproToneFair => 'متوسط';

  @override
  String get reproToneGood => 'جيد';

  @override
  String get reproTonePoor => 'ضعيف';

  @override
  String get reproUterus => 'الرحم';

  @override
  String get reproInseminationAdvice => 'نصيحة موعد التلقيح';

  @override
  String get reproAdviceAsap => 'في أقرب وقت ممكن';

  @override
  String get reproAdviceTonight => 'الليلة';

  @override
  String get reproAdviceTomorrowMorning => 'غداً صباحاً';

  @override
  String get reproAdviceTomorrowEvening => 'غداً مساءً';

  @override
  String get reproAdviceDayAfterMorning => 'بعد غد (صباحاً)';

  @override
  String get reproAdviceDayAfterEvening => 'بعد غد (مساءً)';

  @override
  String get reproAdvice3DaysLater => 'بعد 3 أيام';

  @override
  String get reproAdvice4DaysLater => 'بعد 4 أيام';

  @override
  String get reproUltrasoundImages => 'صور السونار';

  @override
  String get reproNextVisit => 'الزيارة القادمة';

  @override
  String get reproDueToday => 'مستحق اليوم';

  @override
  String get reproOverdueRechecks => 'متابعات متأخرة';

  @override
  String get reproActiveMonitoring => 'تحت المتابعة النشطة';

  @override
  String get reproConfirmedPregnant => 'حالات عشار مؤكدة';

  @override
  String get reproCycleProgression => 'تطور الدورة';

  @override
  String get reproMedicationNotes => 'ملاحظات الأدوية';

  @override
  String get reproSignAndLock => 'توقيع وقفل';

  @override
  String get reproSignedAndLocked => 'موقع ومقفل';

  @override
  String get reproExportPdf => 'تصدير PDF';

  @override
  String get reproNoCasesYet => 'لا توجد حالات تناسليات مسجلة بعد.';

  @override
  String get reproNoVisitsYet => 'لم يتم تسجيل زيارات بعد.';

  @override
  String get reproSelectFemalePatient => 'اختر أنثى';

  @override
  String get reproAutoEddHint => 'اتركه فارغاً للحساب التلقائي حسب النوع';

  @override
  String get reproSaveVisit => 'حفظ الزيارة';

  @override
  String get reproUploadUltrasound => 'رفع صورة سونار';

  @override
  String get reproAdministerDose => 'صرف جرعة';

  @override
  String get clients => 'العملاء';

  @override
  String get clientsDirectory => 'العملاء والمُلاك';

  @override
  String get manageClientsSubtitle => 'مُلاك الحيوانات والإسطبلات والمزارع';

  @override
  String get newClient => 'عميل جديد';

  @override
  String get addNewClient => 'إضافة عميل جديد';

  @override
  String get editClient => 'تعديل بيانات العميل';

  @override
  String get clientDetails => 'تفاصيل العميل';

  @override
  String get searchClientsHint =>
      'ابحث باسم العميل أو الهاتف أو الشخص المسؤول...';

  @override
  String get clientType => 'تصنيف العميل';

  @override
  String get individualOwner => 'مالك فردي';

  @override
  String get farmManager => 'مدير مزرعة / إسطبل';

  @override
  String get livestockEnterprise => 'مؤسسة ثروة حيوانية';

  @override
  String get contactPerson => 'الشخص المسؤول / الممثل';

  @override
  String get contactPersonHint => 'مثال: مدير الإسطبل أو الممثل الرسمي';

  @override
  String get secondaryPhone => 'هاتف ثانوي';

  @override
  String get secondaryPhoneHint => 'مثال: +971 55 987 6543';

  @override
  String get clientNotes => 'ملاحظات الحساب والتعامل';

  @override
  String get clientNotesHint => 'تعليمات الأمن الحيوي أو الوصول أو الفوترة...';

  @override
  String get selectClient => 'اختر المالك / العميل';

  @override
  String get selectClientHint => 'اضغط لاختيار عميل مسجل...';

  @override
  String get pleaseSelectClient => 'يرجى اختيار المالك / العميل';

  @override
  String get noClientsYet => 'لا يوجد عملاء مسجلون في هذه العيادة بعد';

  @override
  String noClientsMatching(String query) {
    return 'لا يوجد عملاء مطابقون لـ \"$query\"';
  }

  @override
  String get noClientsEmptySubtitle =>
      'اضغط على \"+ عميل جديد\" بالأسفل لتسجيل أول عميل.';

  @override
  String get clientSavedSuccess => 'تم حفظ العميل وإضافته للمزامنة!';

  @override
  String get clientUpdatedSuccess =>
      'تم تحديث بيانات العميل وإضافتها للمزامنة!';

  @override
  String get registeredPatients => 'المرضى المسجلون';

  @override
  String get noPatientsForClient => 'لا توجد حيوانات مسجلة لهذا العميل بعد.';

  @override
  String get addPatientForClient => 'إضافة حيوان';

  @override
  String patientsCountLabel(int count) {
    return '$count حيوانات';
  }

  @override
  String get changeClient => 'تغيير';

  @override
  String get tapToSelectClient => 'اضغط لاختيار عميل أو + لإضافة جديد';

  @override
  String get phoneMinLengthError => 'يجب أن لا يقل رقم الهاتف عن 3 أحرف';

  @override
  String get phoneMaxLengthError => 'لا يمكن أن يتجاوز رقم الهاتف 32 حرفاً';

  @override
  String get addressMaxLengthError => 'لا يمكن أن يتجاوز العنوان 255 حرفاً';

  @override
  String get medicationScheduleTab => 'جدول الأدوية';

  @override
  String get addMedicationCourse => 'إضافة كورس علاجي';

  @override
  String get startMedicationCourse => 'بدء كورس علاجي';

  @override
  String get firstDoseAdministeredNowHint =>
      'يتم صرف الجرعة الأولى الآن؛ وتُجدول باقي الجرعات تلقائياً.';

  @override
  String get activeMedicationsOnPatient => 'أدوية نشطة موصوفة حالياً للمريض';

  @override
  String get selectMedication => 'الدواء / المنتج';

  @override
  String get doseQuantityLabel => 'كمية الجرعة';

  @override
  String get routeLabel => 'طريقة الإعطاء';

  @override
  String get frequencyLabel => 'التكرار';

  @override
  String get durationDaysLabel => 'المدة (بالأيام)';

  @override
  String get instructionsLabel => 'التعليمات / الملاحظات';

  @override
  String get freqOnce => 'جرعة واحدة فقط';

  @override
  String get freqQ6h => 'كل 6 ساعات';

  @override
  String get freqQ8h => 'كل 8 ساعات';

  @override
  String get freqQ12h => 'كل 12 ساعة';

  @override
  String get freqQ24h => 'مرة يومياً';

  @override
  String get freqQ48h => 'كل 48 ساعة';

  @override
  String get startCourseAndGiveFirst => 'بدء الكورس وصرف الجرعة #1';

  @override
  String get noMedicationCoursesYet => 'لم يتم وصف أي كورسات علاجية بعد.';

  @override
  String get administerNow => 'إعطاء';

  @override
  String get skipDose => 'تخطي';

  @override
  String get stopCourse => 'إيقاف الكورس';

  @override
  String get doseStatusPending => 'قيد الانتظار';

  @override
  String get doseStatusOverdue => 'متأخرة';

  @override
  String get doseStatusAdministered => 'تم الصرف';

  @override
  String get doseStatusSkipped => 'تم التخطي';

  @override
  String get doseStatusCancelled => 'ملغاة';

  @override
  String get courseStatusActive => 'نشط';

  @override
  String get courseStatusCompleted => 'مكتمل';

  @override
  String get courseStatusDiscontinued => 'متوقف';

  @override
  String get confirmAdministerDose => 'تأكيد إعطاء الجرعة';

  @override
  String get skipReasonLabel => 'سبب التخطي';

  @override
  String get stopCourseReasonLabel => 'سبب إيقاف الكورس';

  @override
  String get reasonRequired => 'يرجى كتابة السبب.';

  @override
  String get medicationCourseCreated =>
      'تم بدء الكورس العلاجي وصرف الجرعة الأولى.';

  @override
  String get scheduledDoseAdministered => 'تم تأكيد إعطاء الجرعة المجدولة.';

  @override
  String get scheduledDoseSkipped => 'تم تسجيل تخطي الجرعة المجدولة.';

  @override
  String get medicationCourseStopped => 'تم إيقاف الكورس العلاجي.';

  @override
  String get medicationRemindersSettings => 'تنبيهات مواعيد الأدوية';

  @override
  String get medicationRemindersHint =>
      'تذكير قبل الجرعات المجدولة وأوقات الشيفتات اليومية';

  @override
  String get remindBeforeDoseMinutes => 'التذكير قبل الجرعة (بالدقائق)';

  @override
  String get dailyShiftReminderTimes => 'أوقات التذكير اليومية للشيفتات';

  @override
  String get addReminderTime => 'إضافة وقت';

  @override
  String get medicationRemindersUpdated => 'تم تحديث إعدادات تنبيهات الأدوية.';

  @override
  String get doseAmountRequired => 'أدخل جرعة أكبر من 0';

  @override
  String get durationDaysRangeError => 'أدخل من 1 إلى 90 يوم';

  @override
  String get medicationLabel => 'دواء';

  @override
  String get doseNotPendingError => 'هذه الجرعة المجدولة لم تعد قيد الانتظار.';

  @override
  String get medicationOrderNotActiveError =>
      'هذا الكورس العلاجي لم يعد نشطاً.';

  @override
  String get medicationActionFailedError =>
      'تعذّر إتمام الإجراء الدوائي. يرجى المحاولة مرة أخرى.';

  @override
  String get clinicalPlanTab => 'الخطة';

  @override
  String get clinicalPlanTitle => 'خطة الرعاية السريرية';

  @override
  String get todayLabel => 'اليوم';

  @override
  String get myPlanScope => 'خطتي';

  @override
  String get allClinicScope => 'كل العيادة';

  @override
  String get scheduleTaskShort => 'إضافة مهمة';

  @override
  String get scheduleCareTask => 'جدولة مهمة رعاية';

  @override
  String get noClinicalPlanItems =>
      'لا توجد مهام رعاية أو زيارات مجدولة لهذا اليوم.';

  @override
  String casesCountLabel(int count) {
    return '$count حالات';
  }

  @override
  String pendingTasksCountLabel(int count) {
    return '$count قيد الانتظار';
  }

  @override
  String completedTasksCountLabel(int count) {
    return '$count مكتملة';
  }

  @override
  String pendingMedsBadge(int count) {
    return '$count أدوية';
  }

  @override
  String get reproductiveFollowupsTitle => 'متابعات التناسل';

  @override
  String get openCase => 'فتح الحالة';

  @override
  String get openVisit => 'فتح الزيارة';

  @override
  String get freeIncluded => 'مجاني / مشمول';

  @override
  String get markCompleted => 'تم التنفيذ';

  @override
  String get rescheduleLabel => 'إعادة جدولة';

  @override
  String get skipLabel => 'تخطي';

  @override
  String get cancelSeriesLabel => 'إلغاء السلسلة';

  @override
  String get cancelSeriesTitle => 'إلغاء السلسلة المتبقية';

  @override
  String get cancelSeriesConfirm =>
      'هل تريد إلغاء جميع المهام المتبقية قيد الانتظار في هذه السلسلة؟';

  @override
  String get confirmCancelSeries => 'تأكيد الإلغاء';

  @override
  String get completeCareTask => 'إتمام مهمة الرعاية';

  @override
  String get invoicePriceLabel => 'سعر الفاتورة';

  @override
  String get completionNotesOptional => 'ملاحظات الإتمام (اختياري)';

  @override
  String get skipCareTask => 'تخطي مهمة الرعاية';

  @override
  String get confirmSkip => 'تأكيد التخطي';

  @override
  String get clinicalCaseLabel => 'الحالة السريرية';

  @override
  String get clinicServiceOptional => 'خدمة العيادة (اختياري)';

  @override
  String get customTaskManual => 'مهمة مخصصة (إدخال يدوي)';

  @override
  String get careTaskTitle => 'عنوان المهمة';

  @override
  String get requiredField => 'هذا الحقل مطلوب.';

  @override
  String get categoryLabel => 'التصنيف';

  @override
  String get priceLabel => 'السعر';

  @override
  String get optionalTime => 'الوقت (اختياري)';

  @override
  String get recurrenceLabel => 'التكرار';

  @override
  String get occurrencesLabel => 'العدد';

  @override
  String get notesOptional => 'ملاحظات (اختياري)';

  @override
  String get selectCaseRequired => 'يرجى اختيار حالة سريرية نشطة.';

  @override
  String get careCategoryWoundCare => 'تغيير على جرح / ضماد';

  @override
  String get careCategoryClinicalCheck => 'فحص سريري';

  @override
  String get careCategoryFollowUp => 'متابعة حالة';

  @override
  String get careCategorySurgery => 'جراحة / خياطة';

  @override
  String get careCategorySutureRemoval => 'فك غرز / خياطة';

  @override
  String get careCategoryLabSample => 'عينة معمل';

  @override
  String get careCategoryImaging => 'أشعة / سونار';

  @override
  String get careCategoryVaccination => 'تطعيم';

  @override
  String get careCategoryOther => 'أخرى';

  @override
  String get recurrenceOnce => 'مرة واحدة';

  @override
  String get recurrenceDaily => 'يومياً';

  @override
  String get recurrenceEvery2Days => 'كل يومين';

  @override
  String get recurrenceEvery3Days => 'كل 3 أيام';

  @override
  String get recurrenceWeekly => 'أسبوعياً';

  @override
  String get careTaskStatusPending => 'قيد الانتظار';

  @override
  String get careTaskStatusCompleted => 'مكتملة';

  @override
  String get careTaskStatusSkipped => 'تم التخطي';

  @override
  String get careTaskStatusCancelled => 'ملغاة';

  @override
  String get visitDateAndTime => 'تاريخ ووقت الزيارة';

  @override
  String get carePlanRemindersToggle => 'تنبيهات خطة الرعاية السريرية';

  @override
  String get billingFoundationsTitle => 'أساسيات الفواتير';

  @override
  String get suppliersTitle => 'الموردون';

  @override
  String get taxesTitle => 'الضرائب';

  @override
  String get discountsTitle => 'الخصومات';

  @override
  String get addSupplier => 'إضافة مورد';

  @override
  String get editSupplier => 'تعديل مورد';

  @override
  String get saveSupplier => 'حفظ المورد';

  @override
  String get supplierName => 'اسم المورد';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get taxNumber => 'الرقم الضريبي';

  @override
  String get addressLabel => 'العنوان';

  @override
  String get notesLabel => 'ملاحظات';

  @override
  String get searchSuppliersHint => 'ابحث عن مورد...';

  @override
  String get noSuppliersFound => 'لا يوجد موردون';

  @override
  String get supplierSaved => 'تم حفظ المورد';

  @override
  String get supplierArchived => 'تمت أرشفة المورد';

  @override
  String get addTax => 'إضافة ضريبة';

  @override
  String get editTax => 'تعديل ضريبة';

  @override
  String get saveTax => 'حفظ الضريبة';

  @override
  String get taxName => 'اسم الضريبة';

  @override
  String get taxRatePercent => 'النسبة (%)';

  @override
  String get noTaxesFound => 'لا توجد ضرائب مسجلة';

  @override
  String get taxSaved => 'تم حفظ الضريبة';

  @override
  String get taxArchived => 'تمت أرشفة الضريبة';

  @override
  String get addDiscount => 'إضافة خصم';

  @override
  String get editDiscount => 'تعديل خصم';

  @override
  String get saveDiscount => 'حفظ الخصم';

  @override
  String get discountName => 'اسم الخصم';

  @override
  String get discountType => 'النوع';

  @override
  String get discountValue => 'القيمة';

  @override
  String get discountPercentage => 'نسبة مئوية';

  @override
  String get discountFixedAmount => 'مبلغ ثابت';

  @override
  String get noDiscountsFound => 'لا توجد خصومات مسجلة';

  @override
  String get discountSaved => 'تم حفظ الخصم';

  @override
  String get discountArchived => 'تمت أرشفة الخصم';

  @override
  String get billingScopeLabel => 'النطاق';

  @override
  String get billingScopeAll => 'الكل';

  @override
  String get billingScopeBoth => 'المبيعات والمشتريات';

  @override
  String get billingScopeSales => 'المبيعات فقط';

  @override
  String get billingScopePurchases => 'المشتريات فقط';

  @override
  String get activeLabel => 'نشط';

  @override
  String get inactiveLabel => 'موقوف';

  @override
  String get archiveAction => 'أرشفة';

  @override
  String get requiredFieldError => 'هذا الحقل مطلوب';

  @override
  String get invalidNumberError => 'أدخل رقماً صحيحاً';

  @override
  String get percentageRangeError => 'النسبة يجب أن تكون بين 0 و 100';

  @override
  String get nonNegativeNumberError => 'القيمة يجب أن تكون 0 أو أكثر';

  @override
  String get purchasesTitle => 'فواتير الشراء';

  @override
  String get newPurchaseTitle => 'فاتورة شراء جديدة';

  @override
  String get editPurchaseTitle => 'تعديل فاتورة الشراء';

  @override
  String get purchaseDetailTitle => 'فاتورة الشراء';

  @override
  String get searchPurchasesHint => 'ابحث برقم الفاتورة أو المورد...';

  @override
  String get allFilter => 'الكل';

  @override
  String get purchaseStatusDraft => 'مسودة';

  @override
  String get purchaseStatusPosted => 'مرحلة';

  @override
  String get purchaseStatusCancelled => 'ملغاة';

  @override
  String get paymentStatusUnpaid => 'غير مدفوعة';

  @override
  String get paymentStatusPartial => 'مدفوعة جزئياً';

  @override
  String get paymentStatusPaid => 'مدفوعة';

  @override
  String get noPurchasesFound => 'لا توجد فواتير شراء';

  @override
  String get itemsCountLabel => 'بنود';

  @override
  String get retryAction => 'إعادة المحاولة';

  @override
  String get cancelAction => 'إلغاء';

  @override
  String get deleteAction => 'حذف';

  @override
  String get saveAction => 'حفظ';

  @override
  String get deleteDraftTitle => 'حذف المسودة';

  @override
  String get deleteDraftConfirm => 'هل أنت متأكد من حذف مسودة الفاتورة هذه؟';

  @override
  String get purchasePostedSuccess => 'تم ترحيل فاتورة الشراء واستلام المخزون';

  @override
  String get purchaseSavedSuccess => 'تم حفظ فاتورة الشراء كمسودة';

  @override
  String get purchaseDeletedSuccess => 'تم حذف مسودة فاتورة الشراء';

  @override
  String get postAndReceiveAction => 'ترحيل واستلام المخزون';

  @override
  String get recordPaymentAction => 'تسجيل دفعة';

  @override
  String get paymentAmount => 'مبلغ الدفعة';

  @override
  String get paymentExceedsRemainingError => 'المبلغ يتجاوز الرصيد المتبقي';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get paymentMethodCash => 'نقدي';

  @override
  String get paymentMethodBankTransfer => 'تحويل بنكي';

  @override
  String get paymentMethodCard => 'بطاقة';

  @override
  String get paymentMethodCheck => 'شيك';

  @override
  String get referenceNumber => 'رقم المرجع';

  @override
  String get paymentRecordedSuccess => 'تم تسجيل الدفعة بنجاح';

  @override
  String get invoiceItemsTitle => 'بنود الفاتورة';

  @override
  String get taxLabel => 'الضريبة';

  @override
  String get expiryDateLabel => 'تاريخ الانتهاء';

  @override
  String get paymentsHistoryTitle => 'سجل المدفوعات';

  @override
  String get noPaymentsRecorded => 'لا توجد مدفوعات مسجلة بعد';

  @override
  String get invoiceDateLabel => 'تاريخ الفاتورة';

  @override
  String get subtotalLabel => 'المجموع الفرعي';

  @override
  String get discountLabel => 'الخصم';

  @override
  String get totalAmountLabel => 'الإجمالي النهائي';

  @override
  String get paidAmountLabel => 'المبلغ المدفوع';

  @override
  String get remainingBalanceLabel => 'المبلغ المتبقي';

  @override
  String get searchMedicationHint => 'ابحث عن الدواء بالاسم أو الكود...';

  @override
  String get supplierRequiredError => 'يرجى اختيار المورد';

  @override
  String get invoiceItemsRequiredError => 'يرجى إضافة بند واحد على الأقل';

  @override
  String get batchAndExpiryRequiredError =>
      'رقم التشغيلة وتاريخ الانتهاء مطلوبان للترحيل';

  @override
  String get selectSupplierHint => 'اختر المورد';

  @override
  String get supplierInvoiceNumberLabel => 'رقم فاتورة المورد';

  @override
  String get addMedicationAction => 'إضافة دواء';

  @override
  String get noItemsAddedYet =>
      'لم تتم إضافة بنود بعد. اضغط إضافة دواء بالأعلى.';

  @override
  String get splitBatchAction => '+ تشغيلة أخرى';

  @override
  String get qtyContainersLabel => 'الكمية (عبوات)';

  @override
  String get unitPriceLabel => 'سعر العبوة';

  @override
  String get autoBatchAction => 'تلقائي';

  @override
  String get noTaxOption => 'بدون ضريبة (0%)';

  @override
  String get savedDiscountRuleLabel => 'قاعدة خصم محفوظة';

  @override
  String get manualDiscountOption => 'بدون / خصم يدوي';

  @override
  String get discountTypeLabel => 'نوع الخصم';

  @override
  String get noDiscountOption => 'بدون خصم';

  @override
  String get discountFixed => 'مبلغ ثابت';

  @override
  String get initialPaymentLabel => 'الدفعة الأولى (تُطبق عند الترحيل)';

  @override
  String get saveAsDraftAction => 'حفظ كمسودة';

  @override
  String get saveAndPostAction => 'حفظ وترحيل';

  @override
  String get paymentStatusLabel => 'حالة الدفع';

  @override
  String get deferredUnpaidLabel => 'مؤجل (غير مدفوعة)';

  @override
  String get paymentDueDateLabel => 'تاريخ الاستحقاق';

  @override
  String get inventoryProductsTitle => 'الأدوية والمنتجات';

  @override
  String get searchProductsHint => 'ابحث باسم الدواء أو الكود...';

  @override
  String get noProductsFound => 'لا توجد منتجات';

  @override
  String get productDetailsTitle => 'تفاصيل المنتج';

  @override
  String get editProductTitle => 'تعديل المنتج';

  @override
  String get currentBalanceLabel => 'الرصيد الحالي';

  @override
  String get reorderPointLabel => 'نقطة إعادة الطلب';

  @override
  String get defaultTaxLabel => 'الضريبة الافتراضية';

  @override
  String get defaultPurchasePriceLabel => 'سعر الشراء الافتراضي';

  @override
  String get sellingPriceLabel => 'سعر البيع';

  @override
  String get contentPerContainerLabel => 'المحتوى / العبوة';

  @override
  String get packageDescriptionLabel => 'وصف العبوة';

  @override
  String get baseUnitLabel => 'الوحدة الأساسية';

  @override
  String get skuLabel => 'كود الصنف (SKU)';

  @override
  String get productNameLabel => 'اسم الدواء / الصنف';

  @override
  String get recentMovementsTitle => 'أحدث حركات المخزون';

  @override
  String get noMovementsRecorded => 'لا توجد حركات مسجلة بعد';

  @override
  String get productUpdatedSuccess => 'تم تحديث بيانات المنتج بنجاح';

  @override
  String get lowStockLabel => 'نقص مخزون';

  @override
  String get movementStockIntake => 'توريد للمخزون';

  @override
  String get movementDispense => 'صرف';

  @override
  String get movementDoseAdministered => 'جرعة معطاة';

  @override
  String get movementWasteDiscard => 'هالك / إعدام';

  @override
  String get movementAuditAdjustment => 'تعديل تدقيقي';

  @override
  String get movementTransfer => 'نقل مخزون';

  @override
  String get salesInvoicesTitle => 'فواتير المبيعات';

  @override
  String get casesPendingBilling => 'حالات بانتظار الفوترة';

  @override
  String get newSalesInvoice => 'فاتورة جديدة';

  @override
  String get editSalesInvoice => 'تعديل فاتورة المبيعات';

  @override
  String get searchSalesHint => 'رقم الفاتورة، العميل، أو رقم الحالة...';

  @override
  String get invoiceStatusDraft => 'مسودة';

  @override
  String get invoiceStatusPosted => 'مرحّلة';

  @override
  String get noSalesInvoicesYet => 'لا توجد فواتير مبيعات بعد';

  @override
  String get noCasesPendingBilling => 'لا توجد حالات بانتظار الفوترة';

  @override
  String get unbilledItemsLabel => 'بند غير مفوتر';

  @override
  String get billCaseAction => 'فوترة الحالة';

  @override
  String get salesFormValidationError =>
      'اختر العميل وأضف بنداً واحداً على الأقل.';

  @override
  String get salesInvoiceSavedSuccess => 'تم حفظ فاتورة المبيعات كمسودة';

  @override
  String get salesInvoicePostedSuccess => 'تم ترحيل فاتورة المبيعات بنجاح';

  @override
  String get clientLabel => 'العميل';

  @override
  String get patientLabel => 'المريض';

  @override
  String get caseLabel => 'الحالة';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get addServiceAction => 'إضافة خدمة';

  @override
  String get addPharmacyBoxAction => 'إضافة دواء';

  @override
  String get quantityLabel => 'الكمية';

  @override
  String get noTaxLabel => 'بدون ضريبة (0%)';

  @override
  String get noneLabel => 'بدون';

  @override
  String get paidInFullLabel => 'مدفوعة بالكامل';

  @override
  String get partialPaymentLabel => 'دفعة جزئية';

  @override
  String get grandTotalLabel => 'الإجمالي النهائي';

  @override
  String get saveDraftAction => 'حفظ كمسودة';

  @override
  String get postInvoiceAction => 'ترحيل الفاتورة';

  @override
  String get amountLabel => 'المبلغ';

  @override
  String get paymentMethodLabel => 'طريقة الدفع';

  @override
  String get pharmacySaleAction => 'بيع صيدلية';

  @override
  String get clinicalInvoiceLabel => 'فاتورة حالة';

  @override
  String get allTypesFilter => 'كل الأنواع';

  @override
  String get clinicalTypeLabel => 'سريري';

  @override
  String get pharmacyTypeLabel => 'صيدلية';

  @override
  String get walkInCustomerLabel => 'عميل نقدي (عابر)';

  @override
  String get registeredClientLabel => 'عميل مسجل';

  @override
  String get customerNameOptionalLabel => 'اسم العميل (اختياري)';

  @override
  String get customerPhoneOptionalLabel => 'هاتف العميل (اختياري)';

  @override
  String get customerLabel => 'العميل';

  @override
  String get purchaseReturnsTitle => 'مرتجعات المشتريات';

  @override
  String get newPurchaseReturn => 'مرتجع مشتريات جديد';

  @override
  String get invoiceLinkedReturn => 'مرتبط بفاتورة';

  @override
  String get standaloneReturn => 'مرتجع عام';

  @override
  String get returnDateLabel => 'تاريخ المرتجع';

  @override
  String get returnReasonLabel => 'سبب الإرجاع';

  @override
  String get sealedStockLabel => 'مقفولة';

  @override
  String get maxReturnableLabel => 'الحد الأقصى';

  @override
  String get expiredLabel => 'منتهي الصلاحية';

  @override
  String get creditAppliedLabel => 'المخصوم من الفاتورة';

  @override
  String get refundableAmountLabel => 'المستحق للاسترداد';

  @override
  String get refundedAmountLabel => 'المسترد فعلياً';

  @override
  String get remainingRefundLabel => 'المتبقي للاسترداد';

  @override
  String get recordRefundAction => 'تسجيل استرداد';

  @override
  String get postAndDeductAction => 'ترحيل وخصم المخزون';

  @override
  String get settledStatus => 'تمت التسوية';

  @override
  String get partiallyReturnedLabel => 'مرتجع جزئي';

  @override
  String get fullyReturnedLabel => 'مرتجع كلي';

  @override
  String get createReturnAction => 'إنشاء مرتجع';

  @override
  String get returnedAmountLabel => 'قيمة المرتجعات';

  @override
  String get netTotalLabel => 'الصافي';

  @override
  String get linkedReturnsLabel => 'المرتجعات المرتبطة';

  @override
  String get noPurchaseReturns => 'لا توجد مرتجعات مشتريات.';

  @override
  String get selectPurchaseInvoicePrompt => 'اختر فاتورة شراء مرحّلة';

  @override
  String get addBatchToReturnPrompt => 'إضافة تشغيلة مقفولة للمرتجع';

  @override
  String get purchaseReturnSavedSuccess => 'تم حفظ مرتجع المشتريات.';

  @override
  String get purchaseReturnPostedSuccess => 'تم ترحيل المرتجع وخصم المخزون.';

  @override
  String get purchaseReturnDeletedSuccess => 'تم حذف مسودة المرتجع.';

  @override
  String get refundRecordedSuccess => 'تم تسجيل دفعة الاسترداد.';

  @override
  String get stockAdjustmentsTitle => 'تعديل المخزن';

  @override
  String get newStockAdjustment => 'تعديل مخزن جديد';

  @override
  String get openingStockType => 'رصيد افتتاحي';

  @override
  String get increaseType => 'زيادة كمية';

  @override
  String get decreaseType => 'نقص كمية';

  @override
  String get noStockAdjustments => 'لا توجد تعديلات مخزن مسجلة بعد.';

  @override
  String get adjustmentReasonRequiredLabel => 'السبب (إلزامي)';

  @override
  String get stockAdjustmentSavedSuccess => 'تم تسجيل تعديل المخزن.';

  @override
  String get clientAttachmentsTitle => 'ملحقات العميل';

  @override
  String get clientAttachmentsSubtitle =>
      'الصور ومستندات PDF المرفقة بملف هذا العميل.';

  @override
  String get addAttachmentAction => 'إضافة ملحق';

  @override
  String get noClientAttachments => 'لم يتم رفع أي ملحقات لهذا العميل بعد.';

  @override
  String get cameraSourceLabel => 'الكاميرا';

  @override
  String get gallerySourceLabel => 'المعرض';

  @override
  String get pdfDocumentSourceLabel => 'PDF';

  @override
  String get attachmentTitleOptionalLabel => 'العنوان (اختياري)';

  @override
  String get attachmentTitleHint =>
      'مثال: البطاقة الشخصية، العقد، التاريخ الطبي PDF';

  @override
  String get uploadAttachmentAction => 'رفع الملحق';

  @override
  String get uploadingAttachment => 'جاري الرفع...';

  @override
  String get clientAttachmentUploadedSuccess => 'تم رفع ملحق العميل بنجاح.';

  @override
  String get clientAttachmentDeletedSuccess => 'تم حذف ملحق العميل بنجاح.';

  @override
  String get deleteAttachmentTitle => 'حذف الملحق';

  @override
  String get deleteAttachmentConfirm => 'هل أنت متأكد من حذف هذا الملحق؟';

  @override
  String get pdfDocumentLabel => 'مستند PDF';

  @override
  String get imageAttachmentLabel => 'صورة';

  @override
  String get pendingSyncLabel => 'في انتظار المزامنة';

  @override
  String get unableToOpenPdf => 'تعذر فتح مستند PDF.';

  @override
  String get unableToPickFile => 'تعذر اختيار الملف.';

  @override
  String get caseNotesLabel => 'ملاحظة الحالة / تعليمات للفريق المعالج';

  @override
  String get caseNotesHint =>
      'أضف تعليمات أو ملاحظات مهمة للأطباء الذين سيعملون على هذه الحالة...';

  @override
  String get medicationRecordTitle => 'سجل الأدوية (MAR)';

  @override
  String get medicationRecordSubtitle =>
      'جدول مجمّع لكورسات الأدوية بالعيادة والمواعيد والأطباء';

  @override
  String get activeCoursesLabel => 'الكورسات النشطة';

  @override
  String get overdueDosesLabel => 'الجرعات المتأخرة';

  @override
  String get dueTodayLabel => 'مستحقة اليوم';

  @override
  String get completedCoursesLabel => 'الكورسات المكتملة';

  @override
  String get searchMedicationRecordHint =>
      'ابحث بالمريض، رقم الحالة، الدواء، أو الطبيب...';

  @override
  String get allStatusesLabel => 'كل الحالات';

  @override
  String get allSchedulesLabel => 'كل الجداول';

  @override
  String get overdueOnlyLabel => 'المتأخرة فقط';

  @override
  String get fromToLabel => 'من ← إلى';

  @override
  String get prescribedByLabel => 'وصفه';

  @override
  String get noMedicationRecordMatches =>
      'لا توجد كورسات أدوية تطابق الفلاتر الحالية.';

  @override
  String get medFreqOnce => 'جرعة واحدة';

  @override
  String get medFreqQ6h => 'كل 6 ساعات (4 مرات/يوم)';

  @override
  String get medFreqQ8h => 'كل 8 ساعات (3 مرات/يوم)';

  @override
  String get medFreqQ12h => 'كل 12 ساعة (مرتين/يوم)';

  @override
  String get medFreqQ24h => 'مرة يومياً';

  @override
  String get medFreqQ48h => 'كل 48 ساعة';

  @override
  String get medStatusActive => 'قيد العلاج';

  @override
  String get medStatusCompleted => 'مكتمل';

  @override
  String get medStatusDiscontinued => 'متوقف';

  @override
  String durationDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يوماً',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String overdueCountBadge(int count) {
    return '$count متأخرة';
  }

  @override
  String get nextDueLabel => 'الجرعة القادمة';

  @override
  String get menuTab => 'القائمة';

  @override
  String get menuSectionBilling => 'الفواتير والمبيعات';

  @override
  String get menuSectionServicesAndInventory => 'الخدمات والمخزن';

  @override
  String get menuSectionClinicalAndAccount => 'الأدوات السريرية والحساب';

  @override
  String get clinicServicesTitle => 'الخدمات والأسعار';

  @override
  String get addClinicService => 'إضافة خدمة';

  @override
  String get editClinicService => 'تعديل خدمة';

  @override
  String get saveClinicService => 'حفظ الخدمة';

  @override
  String get clinicServiceSaved => 'تم حفظ الخدمة بنجاح.';

  @override
  String get clinicServiceArchived => 'تم أرشفة الخدمة بنجاح.';

  @override
  String get archiveClinicServiceConfirmTitle => 'أرشفة الخدمة';

  @override
  String get archiveClinicServiceConfirmMessage =>
      'هل أنت متأكد من أرشفة هذه الخدمة؟ لن تتأثر الفواتير أو مهام الرعاية السابقة.';

  @override
  String get searchServicesHint => 'ابحث باسم الخدمة أو الكود...';

  @override
  String get noClinicServicesFound => 'لا توجد خدمات مسجلة.';

  @override
  String get serviceNameLabel => 'اسم الخدمة';

  @override
  String get serviceCodeLabel => 'الكود (اختياري)';

  @override
  String get defaultPriceLabel => 'السعر الافتراضي';

  @override
  String get serviceCategoryLabel => 'التصنيف';

  @override
  String get freeIncludedLabel => 'مجاني / مشمول';

  @override
  String get serviceDescriptionLabel => 'الوصف (اختياري)';

  @override
  String get allCategoriesFilter => 'الكل';

  @override
  String get clinicSopsTitle => 'التعليمات وإجراءات التشغيل';

  @override
  String get sopDueForReview => 'مستحق للمراجعة';

  @override
  String get sopNewDocument => 'مستند جديد';

  @override
  String get sopEditDocument => 'تعديل المستند';

  @override
  String get sopSearchHint => 'ابحث بالعنوان أو الكود أو الكلمة المفتاحية...';

  @override
  String get sopTypeSops => 'إجراءات التشغيل';

  @override
  String get sopTypeInstructions => 'تعليمات عامة';

  @override
  String get sopTypeInstructionBadge => 'تعليمة';

  @override
  String get sopAllStatuses => 'كل الحالات';

  @override
  String get sopStatusActive => 'نشط';

  @override
  String get sopStatusDraft => 'مسودة';

  @override
  String get sopStatusArchived => 'مؤرشف';

  @override
  String get sopNoDocumentsFound => 'لا توجد تعليمات أو إجراءات تشغيل.';

  @override
  String get sopReviewDueBadge => 'مراجعة مستحقة';

  @override
  String get sopAcknowledged => 'تمت القراءة';

  @override
  String get sopPendingRead => 'بانتظار القراءة';

  @override
  String get sopAcknowledgeRead => 'تأكيد القراءة';

  @override
  String get sopAcknowledgeSuccess => 'تم تسجيل تأكيد القراءة.';

  @override
  String get sopApproveAndPublish => 'اعتماد ونشر';

  @override
  String get sopApproveSuccess => 'تم اعتماد المستند ونشره.';

  @override
  String get sopArchiveConfirmTitle => 'أرشفة المستند؟';

  @override
  String get sopArchiveConfirmMessage =>
      'سيتم أرشفة المستند من المراجع النشطة للعيادة.';

  @override
  String get sopExportPdf => 'تصدير PDF';

  @override
  String get sopPinned => 'مثبت';

  @override
  String get sopEffectiveDate => 'تاريخ التفعيل';

  @override
  String get sopReviewDate => 'تاريخ المراجعة';

  @override
  String get sopResponsiblePerson => 'الشخص المسؤول';

  @override
  String get sopApprovedBy => 'اعتمده';

  @override
  String get sopInstructionDetails => 'تفاصيل التعليمة';

  @override
  String get sopPurpose => 'الهدف';

  @override
  String get sopScope => 'النطاق';

  @override
  String get sopRolesResponsibilities => 'الأدوار والمسؤوليات';

  @override
  String get sopProcedureSteps => 'خطوات الإجراء';

  @override
  String get sopAddStep => 'إضافة خطوة';

  @override
  String get sopStepPhase => 'الخطوة / المرحلة';

  @override
  String get sopStepDescription => 'وصف الخطوة';

  @override
  String get sopSafetyNotes => 'سلامة المرضى واعتبارات المخاطر';

  @override
  String get sopFormsChecklists => 'النماذج وقوائم المراجعة';

  @override
  String get sopAttachments => 'المرفقات';

  @override
  String get sopNoAttachments => 'لا توجد مرفقات بعد.';

  @override
  String get sopVersionHistory => 'سجل الإصدارات';

  @override
  String get sopTitleLabel => 'عنوان المستند';

  @override
  String get sopCodeLabel => 'الكود (اختياري)';

  @override
  String get sopStatusLabel => 'الحالة';

  @override
  String get sopCategoryLabel => 'التصنيف';

  @override
  String get sopTagsLabel => 'كلمات مفتاحية (مفصولة بفاصلة)';

  @override
  String get sopPinToTop => 'تثبيت في الأعلى';

  @override
  String get sopAdvancedSections => 'أقسام الحوكمة المتقدمة';

  @override
  String get sopRegulatoryReferences => 'المراجع التنظيمية';

  @override
  String get sopRecordsDocumentation => 'السجلات والتوثيق';

  @override
  String get sopMonitoringReview => 'المتابعة والمراجعة';

  @override
  String get sopCompliance => 'الامتثال';

  @override
  String get sopVersioning => 'إدارة الإصدارات';

  @override
  String get sopKeepVersion => 'الإبقاء على الإصدار الحالي';

  @override
  String get sopMinorBump => 'تحديث فرعي';

  @override
  String get sopMajorBump => 'تحديث رئيسي';

  @override
  String get sopChangeSummary => 'ملخص التغييرات';

  @override
  String get galleryOption => 'صورة من المعرض';

  @override
  String get pdfOption => 'ملف PDF';

  @override
  String get uploadAction => 'رفع';

  @override
  String get sopCatClinical => 'سريري';

  @override
  String get sopCatSurgery => 'جراحة';

  @override
  String get sopCatEmergency => 'طوارئ';

  @override
  String get sopCatHygiene => 'النظافة والتعقيم';

  @override
  String get sopCatPharmacy => 'الصيدلية';

  @override
  String get sopCatReception => 'الاستقبال';

  @override
  String get sopCatLaboratory => 'المعمل';

  @override
  String get sopCatAdministrative => 'إداري';

  @override
  String get sopCatGeneral => 'عام';

  @override
  String get sopApplicableSpecies => 'الفصائل المشمولة (مفصولة بفاصلة)';

  @override
  String get sopAddRole => 'إضافة دور';

  @override
  String get sopRoleTitle => 'الدور / المسمى';

  @override
  String get sopRoleResponsibility => 'المسؤوليات';

  @override
  String get sopStaffAcknowledgements => 'تأكيدات قراءة الفريق';

  @override
  String get sopNoAcknowledgementsYet => 'لم يسجل أي عضو تأكيد القراءة بعد.';

  @override
  String get sopExpirationDate => 'تاريخ الانتهاء';

  @override
  String get sopAddChecklistItem => 'إضافة بند مراجعة';

  @override
  String get sopChecklistTitle => 'النموذج / قائمة المراجعة';

  @override
  String get sopChecklistNotes => 'ملاحظات';
}
