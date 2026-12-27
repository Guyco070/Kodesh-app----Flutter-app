import 'package:intl/intl.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/helpers/home_summary.dart';
import 'package:kodesh_app/models/upcoming_time.dart';

/// Names used in the JSON that the home-screen widgets and Siri read. The
/// native code (Android `SavedTimes.kt`, iOS `KodeshShared.swift`) reads the
/// same names: change all sides together.
abstract final class HomeWidgetKeys {
  /// The one key in the shared storage; its value is the JSON object below.
  static const storage = 'kodesh_times';

  static const city = 'city';

  /// Language code of the saved text ("he"), for right-to-left layout.
  static const language = 'language';
  static const staleText = 'staleText';

  /// What the widgets show, soonest first. Each has the names below.
  static const items = 'items';
  static const isFast = 'isFast';
  static const title = 'title';
  static const date = 'date';
  static const startLabel = 'startLabel';
  static const startTime = 'startTime';
  static const endLabel = 'endLabel';
  static const endTime = 'endTime';

  /// When the widgets move on to the next item. All moments are wall-clock
  /// times without an offset ("2026-12-25T16:12:00"), read in the device's
  /// time zone.
  static const showUntil = 'showUntil';

  /// The Chanukah candle lighting, shown on its own day together with the
  /// item. Each has [title], [time], [showFrom] and [showUntil].
  static const chanukah = 'chanukah';
  static const time = 'time';
  static const showFrom = 'showFrom';

  /// What Siri says: one list for each question, soonest first.
  static const shabbatAnswers = 'shabbatAnswers';
  static const holidayAnswers = 'holidayAnswers';
  static const fastAnswers = 'fastAnswers';
  static const startAt = 'startAt';
  static const endAt = 'endAt';
  static const startText = 'startText';
  static const endText = 'endText';
}

/// The JSON-ready values to save for the widgets and Siri: everything in
/// [times] that is not over at [now], with its text in [l]'s language.
/// Returns null when nothing is ahead.
Map<String, Object>? homeWidgetData({
  required UpcomingTimes times,
  required DateTime now,
  required String cityName,
  required AppLocalizations l,
}) {
  final time = DateFormat('HH:mm');
  final day = DateFormat.MMMMEEEEd(l.localeName);
  final shortDate = DateFormat.MMMd(l.localeName);
  final stamp = DateFormat("yyyy-MM-dd'T'HH:mm:ss");

  /// A fast that runs into Shabbat (10 Tevet on a Friday) makes way when it
  /// begins, so that the candle lighting is on the widget that day.
  DateTime showUntil(UpcomingTime t) {
    if (t.kind != UpcomingTimeKind.fast) return t.end;
    final runsIntoBlock = times.blocks.any(
      (b) => b.start.isAfter(t.start) && b.start.isBefore(t.end),
    );
    return runsIntoBlock ? t.start : t.end;
  }

  final shown = <UpcomingTime>[
    ...times.blocks,
    ...times.fasts.where((f) => f.kind == UpcomingTimeKind.fast),
  ];
  shown.retainWhere((t) => showUntil(t).isAfter(now));
  shown.sort((a, b) => a.start.compareTo(b.start));
  if (shown.isEmpty) return null;

  Map<String, Object> itemFor(UpcomingTime t) {
    final isFast = t.kind == UpcomingTimeKind.fast;
    final startDate = shortDate.format(t.start);
    return {
      HomeWidgetKeys.isFast: isFast,
      HomeWidgetKeys.title: t.title.isEmpty ? l.shabat : t.title,
      // A longer block ends days later, so show both dates.
      HomeWidgetKeys.date:
          calendarDaysBetween(t.start, t.end) > 1
              ? '$startDate – ${shortDate.format(t.end)}'
              : startDate,
      HomeWidgetKeys.startLabel: isFast ? l.fastBegins : l.candleLighting,
      HomeWidgetKeys.startTime: time.format(t.start),
      HomeWidgetKeys.endLabel: isFast ? l.fastEnds : l.havdalah,
      HomeWidgetKeys.endTime: time.format(t.end),
      HomeWidgetKeys.showUntil: stamp.format(showUntil(t)),
    };
  }

  Map<String, String> answerFor(UpcomingTime t) {
    final startDay = day.format(t.start);
    final startTime = time.format(t.start);
    final endDay = day.format(t.end);
    final endTime = time.format(t.end);
    final (startText, endText) = switch (t.kind) {
      UpcomingTimeKind.shabbat => (
        l.siriShabbatEntry(cityName, startDay, startTime),
        l.siriShabbatExit(cityName, endDay, endTime),
      ),
      UpcomingTimeKind.holiday => (
        l.siriHolidayEntry(t.title, cityName, startDay, startTime),
        l.siriHolidayExit(t.title, cityName, endDay, endTime),
      ),
      UpcomingTimeKind.fast => (
        l.siriFastStart(t.title, cityName, startDay, startTime),
        l.siriFastEnd(t.title, cityName, endDay, endTime),
      ),
    };
    return {
      HomeWidgetKeys.startAt: stamp.format(t.start),
      HomeWidgetKeys.endAt: stamp.format(t.end),
      HomeWidgetKeys.startText: startText,
      HomeWidgetKeys.endText: endText,
    };
  }

  /// Shown from midnight to midnight of the day the candles are lit.
  Map<String, String> chanukahFor(ChanukahLighting c) {
    final from = DateTime(c.time.year, c.time.month, c.time.day);
    return {
      HomeWidgetKeys.title: c.title,
      HomeWidgetKeys.time: time.format(c.time),
      HomeWidgetKeys.showFrom: stamp.format(from),
      HomeWidgetKeys.showUntil: stamp.format(
        DateTime(from.year, from.month, from.day + 1),
      ),
    };
  }

  List<Map<String, String>> answersFor(List<UpcomingTime> list) =>
      list.where((t) => t.end.isAfter(now)).map(answerFor).toList();

  return {
    HomeWidgetKeys.city: cityName,
    HomeWidgetKeys.language: l.localeName,
    HomeWidgetKeys.staleText: l.widgetOpenAppToUpdate,
    HomeWidgetKeys.items: shown.map(itemFor).toList(),
    HomeWidgetKeys.chanukah: times.chanukah.map(chanukahFor).toList(),
    HomeWidgetKeys.shabbatAnswers: answersFor(times.shabbatot),
    HomeWidgetKeys.holidayAnswers: answersFor(times.holidays),
    HomeWidgetKeys.fastAnswers: answersFor(times.fasts),
  };
}
