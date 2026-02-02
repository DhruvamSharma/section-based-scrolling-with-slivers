import 'package:flutter/widgets.dart';
import 'package:tabbed_list_scroll/l10n/gen/app_localizations.dart';

export 'package:tabbed_list_scroll/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
