import 'package:intl/intl.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/helpers/shabbat_countdown.dart';
import 'package:kodesh_app/models/event.dart';

/// Keys of the values the home-screen widgets and Siri read. The native code
/// (Android `ShabbatWidgetProvider`, iOS `KodeshShared.swift`) reads the
/// same names: change both sides together.
abstract final class ShabbatWidgetKeys {
  static const title = 'shabbat_title';
  static const city = 'shabbat_city';
  static const candlesLabel = 'shabbat_candles_label';
  static const havdalahLabel = 'shabbat_havdalah_label';
  static const candlesTime = 'shabbat_candles_time';
  static const havdalahTime = 'shabbat_havdalah_time';
  static const candlesDay = 'shabbat_candles_day';
  static const havdalahDay = 'shabbat_havdalah_day';

  /// Wall-clock times without an offset ("2026-12-25T16:12:00"), read in the
  /// device's time zone to tell when the saved Shabbat is over.
  static const candlesAt = 'shabbat_candles_at';
  static const havdalahAt = 'shabbat_havdalah_at';

  static const siriEntry = 'shabbat_siri_entry';
  static const siriExit = 'shabbat_siri_exit';
  static const staleText = 'shabbat_stale_text';

  /// Language code of the saved text ("he"), for right-to-left layout.
  static const language = 'shabbat_language';

  static const all = [
    title,
    city,
    candlesLabel,
    havdalahLabel,
    candlesTime,
    havdalahTime,
    candlesDay,
    havdalahDay,
    candlesAt,
    havdalahAt,
    siriEntry,
    siriExit,
    staleText,
    language,
  ];
}

/// The values to save for the widgets and Siri: the next (or current)
/// Shabbat in [events] after [now], with its text in [l]'s language.
/// Returns null when [events] has no Shabbat that is still ahead.
Map<String, String>? shabbatWidgetData({
  required List<Event> events,
  required DateTime now,
  required String cityName,
  required AppLocalizations l,
}) {
  final shabbat = shabbatCountdown(events, now)?.shabbat;
  if (shabbat == null) return null;
  final entry = shabbat.entryDate!;
  final release = shabbat.releaseDate!;

  final locale = l.localeName;
  final time = DateFormat('HH:mm');
  final day = DateFormat.MMMMEEEEd(locale);
  final stamp = DateFormat("yyyy-MM-dd'T'HH:mm:ss");
  final parasha = shabbat.parasha;

  return {
    ShabbatWidgetKeys.title:
        (parasha == null || parasha.isEmpty) ? l.shabat : parasha,
    ShabbatWidgetKeys.city: cityName,
    ShabbatWidgetKeys.candlesLabel: l.candleLighting,
    ShabbatWidgetKeys.havdalahLabel: l.havdalah,
    ShabbatWidgetKeys.candlesTime: time.format(entry),
    ShabbatWidgetKeys.havdalahTime: time.format(release),
    ShabbatWidgetKeys.candlesDay: day.format(entry),
    ShabbatWidgetKeys.havdalahDay: day.format(release),
    ShabbatWidgetKeys.candlesAt: stamp.format(entry),
    ShabbatWidgetKeys.havdalahAt: stamp.format(release),
    ShabbatWidgetKeys.siriEntry: l.siriShabbatEntry(
      cityName,
      day.format(entry),
      time.format(entry),
    ),
    ShabbatWidgetKeys.siriExit: l.siriShabbatExit(
      cityName,
      day.format(release),
      time.format(release),
    ),
    ShabbatWidgetKeys.staleText: l.widgetOpenAppToUpdate,
    ShabbatWidgetKeys.language: locale,
  };
}
