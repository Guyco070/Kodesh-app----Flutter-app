import 'dart:convert';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:http/http.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/helpers/app_logger.dart';
import 'package:kodesh_app/helpers/dates.dart';
import 'package:kodesh_app/helpers/shabbat_widget_data.dart';
import 'package:kodesh_app/helpers/upcoming_shabbatot.dart';

/// Saves the times of the next [_weeksAhead] Shabbatot where the home-screen
/// widgets (Android and iOS, which iOS also shows in CarPlay) and the Siri
/// shortcuts read them, and asks the widgets to redraw. Saving several weeks
/// keeps them right when the app isn't opened for a while. Does nothing on
/// the web and on desktop.
abstract final class HomeWidgetService {
  /// The App Group shared by the iOS app and its widget extension. Must match
  /// `Runner.entitlements`, `KodeshWidget.entitlements` and
  /// `KodeshShared.swift`.
  static const appGroupId = 'group.com.pressondev.kodesh';

  /// The `kind` of the iOS widget (`KodeshShabbatWidget.swift`).
  static const iOSWidgetKind = 'KodeshShabbatWidget';

  /// The Android widget's provider class.
  static const androidProvider = 'com.pressondev.kodesh.ShabbatWidgetProvider';

  static const _weeksAhead = 12;

  static bool get _isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// City, language and day of the last successful save: one fetch a day is
  /// enough unless the user changes the city or the language.
  static String? _lastSaved;

  /// The request in progress or done last; an older one that finishes later
  /// must not overwrite it.
  static String? _latestRequest;

  /// Fetches and saves the coming Shabbatot of [cityCode]
  /// ("CC-Name|geonamesId") with text in [languageCode]. On failure the
  /// widgets keep what was saved before.
  static Future<void> refresh({
    required String cityCode,
    required String cityName,
    required String languageCode,
  }) async {
    if (!_isSupported) return;
    final now = DateTime.now();
    final request = '$cityCode/$languageCode/${getDushedFormatedDate(now)}';
    if (request == _lastSaved) return;
    _latestRequest = request;

    try {
      final items = await _fetchItems(cityCode, languageCode, now);
      if (request != _latestRequest) return;
      final data = shabbatWidgetData(
        shabbatot: upcomingShabbatot(items),
        now: now,
        cityCode: cityCode,
        cityName: cityName,
        l: lookupAppLocalizations(Locale(languageCode)),
      );
      if (data == null) return;

      if (defaultTargetPlatform == TargetPlatform.iOS) {
        await HomeWidget.setAppGroupId(appGroupId);
      }
      await HomeWidget.saveWidgetData<String>(
        ShabbatWidgetKeys.storage,
        jsonEncode(data),
      );
      await HomeWidget.updateWidget(
        iOSName: iOSWidgetKind,
        qualifiedAndroidName: androidProvider,
      );
      _lastSaved = request;
    } catch (e, st) {
      // The widget is an extra: a failure here must not break the app.
      logger.w(
        'Could not update the home-screen widget',
        error: e,
        stackTrace: st,
      );
    }
  }

  static Future<List<dynamic>> _fetchItems(
    String cityCode,
    String languageCode,
    DateTime now,
  ) async {
    // From yesterday, so that on Shabbat its own candle lighting is included.
    final from = DateTime(now.year, now.month, now.day - 1);
    final to = DateTime(now.year, now.month, now.day + 7 * _weeksAhead);
    final url = Uri.https('www.hebcal.com', '/hebcal', {
      'v': '1',
      'cfg': 'json',
      'c': 'on',
      's': 'on',
      // Havdalah at nightfall, as in the /shabbat API the app shows.
      'M': 'on',
      'leyning': 'off',
      'start': getDushedFormatedDate(from) as String,
      'end': getDushedFormatedDate(to) as String,
      'geonameid': cityCode.split('|').last,
      'lg': languageCode,
    });
    final response = await get(url);
    if (response.statusCode != 200) {
      throw ClientException('HTTP ${response.statusCode}', url);
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['items'] as List<dynamic>? ?? const [];
  }
}
