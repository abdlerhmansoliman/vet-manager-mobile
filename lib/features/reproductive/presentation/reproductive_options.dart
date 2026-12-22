import '../../../../l10n/app_localizations.dart';

class ReproductiveOption {
  final String value;
  final String Function(AppLocalizations) label;

  const ReproductiveOption(this.value, this.label);
}

class ReproductiveOptions {
  static final List<ReproductiveOption> cycleTypes = [
    ReproductiveOption('breeding_tracking', (l) => l.reproCycleBreedingTracking),
    ReproductiveOption('pregnancy_check', (l) => l.reproCyclePregnancyCheck),
    ReproductiveOption('postpartum_infertility', (l) => l.reproCyclePostpartumInfertility),
    ReproductiveOption('embryo_transfer', (l) => l.reproCycleEmbryoTransfer),
  ];

  static final List<ReproductiveOption> caseStatuses = [
    ReproductiveOption('monitoring', (l) => l.reproStatusMonitoring),
    ReproductiveOption('inseminated', (l) => l.reproStatusInseminated),
    ReproductiveOption('pregnant', (l) => l.reproStatusPregnant),
    ReproductiveOption('empty', (l) => l.reproStatusEmpty),
    ReproductiveOption('delivered', (l) => l.reproStatusDelivered),
    ReproductiveOption('closed', (l) => l.reproStatusClosed),
    ReproductiveOption('cancelled', (l) => l.reproStatusCancelled),
  ];

  static final List<ReproductiveOption> breedingMethods = [
    ReproductiveOption('natural', (l) => l.reproMethodNatural),
    ReproductiveOption('fresh_ai', (l) => l.reproMethodFreshAi),
    ReproductiveOption('cooled_ai', (l) => l.reproMethodCooledAi),
    ReproductiveOption('frozen_ai', (l) => l.reproMethodFrozenAi),
    ReproductiveOption('embryo_transfer', (l) => l.reproCycleEmbryoTransfer),
  ];

  static final List<ReproductiveOption> pregnancyChecks = [
    ReproductiveOption('pregnant', (l) => l.reproStatusPregnant),
    ReproductiveOption('non_pregnant', (l) => l.reproNonPregnant),
  ];

  static final List<ReproductiveOption> uterineEdemaGrades = [
    ReproductiveOption('0', (_) => '0'),
    ReproductiveOption('1', (_) => '1'),
    ReproductiveOption('2', (_) => '2'),
    ReproductiveOption('3', (_) => '3'),
    ReproductiveOption('hyper_edema', (l) => l.reproHyperEdema),
  ];

  static final List<ReproductiveOption> cervixStates = [
    ReproductiveOption('closed', (l) => l.reproCervixClosed),
    ReproductiveOption('semi_closed', (l) => l.reproCervixSemiClosed),
    ReproductiveOption('open', (l) => l.reproCervixOpen),
    ReproductiveOption('semi_open', (l) => l.reproCervixSemiOpen),
    ReproductiveOption('rigid', (l) => l.reproCervixRigid),
    ReproductiveOption('relaxed', (l) => l.reproCervixRelaxed),
  ];

  static final List<ReproductiveOption> uterineTones = [
    ReproductiveOption('fair', (l) => l.reproToneFair),
    ReproductiveOption('good', (l) => l.reproToneGood),
    ReproductiveOption('poor', (l) => l.reproTonePoor),
  ];

  static final List<ReproductiveOption> inseminationAdviceOptions = [
    ReproductiveOption('as_soon_as_possible', (l) => l.reproAdviceAsap),
    ReproductiveOption('tonight', (l) => l.reproAdviceTonight),
    ReproductiveOption('tomorrow_morning', (l) => l.reproAdviceTomorrowMorning),
    ReproductiveOption('tomorrow_evening', (l) => l.reproAdviceTomorrowEvening),
    ReproductiveOption('day_after_tomorrow_morning', (l) => l.reproAdviceDayAfterMorning),
    ReproductiveOption('day_after_tomorrow_evening', (l) => l.reproAdviceDayAfterEvening),
    ReproductiveOption('3_days_later', (l) => l.reproAdvice3DaysLater),
    ReproductiveOption('4_days_later', (l) => l.reproAdvice4DaysLater),
  ];

  static const List<String> ovaryQuickChips = [
    'CL',
    'Ovulated',
    '25mm',
    '30mm',
    '35mm',
    '40mm',
    '45mm',
    '50mm',
    'Cyst',
    'NSF',
  ];

  static String labelFor(AppLocalizations l10n, List<ReproductiveOption> options, String? value) {
    if (value == null || value.isEmpty) return '—';
    for (final opt in options) {
      if (opt.value == value) return opt.label(l10n);
    }
    return value;
  }
}
