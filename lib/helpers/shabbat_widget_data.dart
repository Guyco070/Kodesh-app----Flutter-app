import 'package:intl/intl.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/models/shabat.dart';

/// Names used in the JSON that the home-screen widgets and Siri read. The
/// native code (Android `SavedShabbatot.kt`, iOS `KodeshShared.swift`) reads
/// the same names: change all sides together.
abstract final class ShabbatWidgetKeys {
  /// The one key in the shared storage; its value is the JSON object below.
  static const storage = 'kodesh_shabbatot';

  static const cityCode = 'cityCode';
  static const city = 'city';

  /// Language code of the saved text ("he"), for right-to-left layout.
  static const language = 'language';
  static const candlesLabel = 'candlesLabel';
  static const havdalahLabel = 'havdalahLabel';
  static const staleText = 'staleText';

  /// The list of Shabbatot, soonest first. Each has the names below.
  static const shabbatot = 'shabbatot';
  static const title = 'title';
  static const date = 'date';
  static const candlesTime = 'candlesTime';
  static const havdalahTime = 'havdalahTime';

  /// Wall-clock times without an offset ("2026-12-25T16:12:00"), read in the
  /// device's time zone to tell which saved Shabbat is next.
  static const candlesAt = 'candlesAt';
  static const havdalahAt = 'havdalahAt';
  static const siriEntry = 'siriEntry';
  static const siriExit = 'siriExit';
}

/// The JSON-ready values to save for the widgets and Siri: every Shabbat in
/// [shabbatot] that is not over at [now], soonest first, with its text in
/// [l]'s language. Returns null when none is ahead.
Map<String, Object>? shabbatWidgetData({
  required List<Shabat> shabbatot,
  required DateTime now,
  required String cityCode,
  required String cityName,
  required AppLocalizations l,
}) {
  final ahead =
      shabbatot
          .where(
            (s) =>
                s.entryDate != null &&
                s.releaseDate != null &&
                s.releaseDate!.isAfter(now),
          )
          .toList()
        ..sort((a, b) => a.entryDate!.compareTo(b.entryDate!));
  if (ahead.isEmpty) return null;

  final time = DateFormat('HH:mm');
  final day = DateFormat.MMMMEEEEd(l.localeName);
  final shortDate = DateFormat.MMMd(l.localeName);
  final stamp = DateFormat("yyyy-MM-dd'T'HH:mm:ss");

  Map<String, String> entryFor(Shabat s) {
    final entry = s.entryDate!;
    final release = s.releaseDate!;
    final parasha = s.parasha;
    return {
      ShabbatWidgetKeys.title:
          (parasha == null || parasha.isEmpty) ? l.shabat : parasha,
      ShabbatWidgetKeys.date: shortDate.format(entry),
      ShabbatWidgetKeys.candlesTime: time.format(entry),
      ShabbatWidgetKeys.havdalahTime: time.format(release),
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
    };
  }

  return {
    ShabbatWidgetKeys.cityCode: cityCode,
    ShabbatWidgetKeys.city: cityName,
    ShabbatWidgetKeys.language: l.localeName,
    ShabbatWidgetKeys.candlesLabel: l.candleLighting,
    ShabbatWidgetKeys.havdalahLabel: l.havdalah,
    ShabbatWidgetKeys.staleText: l.widgetOpenAppToUpdate,
    ShabbatWidgetKeys.shabbatot: ahead.map(entryFor).toList(),
  };
}
