import 'package:kodesh_app/models/upcoming_time.dart';
import 'package:kodesh_app/providers/events.dart';

/// Reads the coming Shabbatot, holidays and fasts from the `items` of a
/// Hebcal `/hebcal` response that spans several weeks.
///
/// Unlike [Events.getEventsItemsFromMap] this starts from the candle lighting
/// and not from the parasha, so a Shabbat without a weekly parasha (Chol
/// HaMoed or Yom Tov) is included. Days are recognized by Hebcal's `hebrew`
/// field, which is the same in every language.
UpcomingTimes upcomingTimes(List<dynamic> items) {
  final all = items.cast<Map<String, dynamic>>().toList();
  final yomTovim = <DateTime, Map<String, dynamic>>{};
  final parashot = <DateTime, String>{};
  final fastDays = <DateTime, Map<String, dynamic>>{};
  for (final item in all) {
    final date = _dateOf(item);
    if (date == null) continue;
    final day = DateTime(date.year, date.month, date.day);
    if (item['category'] == 'parashat') {
      parashot[day] = item['title'] as String;
    } else if (item['category'] == 'holiday') {
      if (item['yomtov'] == true) yomTovim[day] = item;
      if (_isFastDay(item)) fastDays[day] = item;
    }
  }

  final blocks = <UpcomingTime>[];
  final shabbatot = <UpcomingTime>[];
  final holidays = <UpcomingTime>[];
  final fasts = <UpcomingTime>[];

  void addBlock(List<Map<String, dynamic>> candles, DateTime end) {
    final names = <String>[];
    UpcomingTime? holiday;
    for (var i = 0; i < candles.length; i++) {
      final start = _dateOf(candles[i])!;
      final day = DateTime(start.year, start.month, start.day + 1);
      final yomTov = yomTovim[day];
      if (day.weekday == DateTime.saturday) {
        shabbatot.add(
          UpcomingTime(
            kind: UpcomingTimeKind.shabbat,
            title: parashot[day] ?? '',
            start: start,
            // When Yom Tov follows, its candles are lit when Shabbat ends.
            end: i + 1 < candles.length ? _dateOf(candles[i + 1])! : end,
          ),
        );
      }
      if (yomTov == null) {
        names.add(parashot[day] ?? candles[i]['memo'] as String? ?? '');
      } else if (holiday == null) {
        final title = _holidayTitle(yomTov);
        names.add(title);
        holiday = UpcomingTime(
          kind: UpcomingTimeKind.holiday,
          title: title,
          start: start,
          end: end,
        );
        holidays.add(holiday);
        if (yomTov['hebrew'] == 'יום כיפור') fasts.add(holiday);
      }
    }
    blocks.add(
      UpcomingTime(
        kind:
            holiday == null
                ? UpcomingTimeKind.shabbat
                : UpcomingTimeKind.holiday,
        title: names.where((n) => n.isNotEmpty).join(' · '),
        start: _dateOf(candles.first)!,
        end: end,
      ),
    );
  }

  final openCandles = <Map<String, dynamic>>[];
  DateTime? fastStart;
  for (final item in all) {
    final date = _dateOf(item);
    if (date == null) continue;
    final category = item['category'];
    if (category == 'candles') {
      openCandles.add(item);
    } else if (category == 'havdalah') {
      if (openCandles.isNotEmpty) addBlock(openCandles, date);
      openCandles.clear();
    } else if (category == 'zmanim' && item['subcat'] == 'fast') {
      if (item['hebrew'] == 'תחילת הצום') {
        fastStart = date;
        continue;
      }
      final fast = fastDays[DateTime(date.year, date.month, date.day)];
      if (fastStart != null && fast != null) {
        fasts.add(
          UpcomingTime(
            kind: UpcomingTimeKind.fast,
            title: _holidayTitle(fast),
            start: fastStart,
            end: date,
          ),
        );
      }
      fastStart = null;
    }
  }

  return UpcomingTimes(
    blocks: blocks,
    shabbatot: shabbatot,
    holidays: holidays,
    fasts: fasts,
    chanukah: [
      for (final item in all)
        if (_isChanukahLighting(item))
          ChanukahLighting(
            title: item['title'] as String,
            time: _dateOf(item)!,
          ),
    ],
  );
}

DateTime? _dateOf(Map<String, dynamic> item) =>
    DateTime.tryParse(Events.getDateWithoutTime(item['date'] as String? ?? ''));

/// The nights of Chanukah have a lighting time; the eighth day has only a date.
bool _isChanukahLighting(Map<String, dynamic> item) =>
    item['category'] == 'holiday' &&
    (item['hebrew'] as String? ?? '').contains('חנוכה') &&
    (item['date'] as String).contains('T');

/// The public fasts. The Fast of the Firstborn (Ta'anit Bechorot) is left
/// out: it is only for some, and would hide the candle lighting of Pesach.
bool _isFastDay(Map<String, dynamic> item) {
  final hebrew = item['hebrew'] as String? ?? '';
  if (hebrew.contains('ערב') || hebrew.contains('בכורות')) return false;
  return item['subcat'] == 'fast' || hebrew.contains('תשעה באב');
}

/// The name without the number of its first day ("Pesach I" is "Pesach").
String _holidayTitle(Map<String, dynamic> item) {
  final title = item['title'] as String;
  // Hebcal's Hebrew name of a postponed fast has its brackets the wrong way.
  if (title.startsWith('(')) return title.replaceAll(RegExp('[()]'), '');
  return title.replaceFirst(RegExp(r'\s(I|א׳)$'), '');
}
