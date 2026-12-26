import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/helpers/app_logger.dart';
import 'package:kodesh_app/helpers/shabbat_widget_data.dart';
import 'package:kodesh_app/models/event.dart';

/// Saves the next Shabbat's times where the home-screen widgets (Android and
/// iOS, which iOS also shows in CarPlay) and the Siri shortcuts read them,
/// and asks the widgets to redraw. Does nothing on the web and on desktop.
abstract final class HomeWidgetService {
  /// The App Group shared by the iOS app, its widget extension and its Siri
  /// intents. Must match the App Group added to both targets in Xcode.
  static const appGroupId = 'group.com.pressondev.kodesh';

  /// The `kind` of the iOS widget (`KodeshShabbatWidget.swift`).
  static const iOSWidgetKind = 'KodeshShabbatWidget';

  /// The Android widget's provider class.
  static const androidProvider = 'com.pressondev.kodesh.ShabbatWidgetProvider';

  static bool get _isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  static bool _groupSet = false;

  /// Saves the Shabbat that [events] holds after now, in [languageCode], and
  /// redraws the widgets. Keeps what was saved before when [events] has no
  /// Shabbat ahead (a week view without one, or a failed fetch).
  static Future<void> saveShabbat({
    required List<Event> events,
    required String cityName,
    required String languageCode,
  }) async {
    if (!_isSupported) return;
    final data = shabbatWidgetData(
      events: events,
      now: DateTime.now(),
      cityName: cityName,
      l: lookupAppLocalizations(Locale(languageCode)),
    );
    if (data == null) return;

    try {
      if (!_groupSet && defaultTargetPlatform == TargetPlatform.iOS) {
        await HomeWidget.setAppGroupId(appGroupId);
        _groupSet = true;
      }
      for (final entry in data.entries) {
        await HomeWidget.saveWidgetData<String>(entry.key, entry.value);
      }
      await HomeWidget.updateWidget(
        iOSName: iOSWidgetKind,
        qualifiedAndroidName: androidProvider,
      );
    } catch (e, st) {
      // A missing widget (not added in Xcode yet) must not break the app.
      logger.w(
        'Could not update the home-screen widget',
        error: e,
        stackTrace: st,
      );
    }
  }
}
