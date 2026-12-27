import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/helpers/home_widget_data.dart';
import 'package:kodesh_app/models/upcoming_time.dart';

UpcomingTime _time(
  UpcomingTimeKind kind,
  String title,
  DateTime start,
  DateTime end,
) => UpcomingTime(kind: kind, title: title, start: start, end: end);

Map<String, Object>? _data(
  DateTime now, {
  List<UpcomingTime> blocks = const [],
  List<UpcomingTime> shabbatot = const [],
  List<UpcomingTime> holidays = const [],
  List<UpcomingTime> fasts = const [],
  List<ChanukahLighting> chanukah = const [],
  String language = 'en',
  String city = 'Jerusalem',
}) => homeWidgetData(
  times: UpcomingTimes(
    blocks: blocks,
    shabbatot: shabbatot,
    holidays: holidays,
    fasts: fasts,
    chanukah: chanukah,
  ),
  now: now,
  cityName: city,
  l: lookupAppLocalizations(Locale(language)),
);

List<Map<String, Object>> _items(Map<String, Object>? data) =>
    data![HomeWidgetKeys.items]! as List<Map<String, Object>>;

Map<String, String> _answer(Map<String, Object>? data, String key) =>
    (data![key]! as List<Map<String, String>>).first;

void main() {
  setUpAll(() async {
    await initializeDateFormatting('he');
    await initializeDateFormatting('en');
  });

  final shabbat = _time(
    UpcomingTimeKind.shabbat,
    'פרשת שמות',
    DateTime(2027, 1, 1, 16, 6),
    DateTime(2027, 1, 2, 17, 26),
  );

  test('returns null when nothing is ahead', () {
    expect(_data(DateTime(2027, 1, 2, 18), blocks: [shabbat]), isNull);
  });

  test('saves the times and the Siri answers in the app language', () {
    final data = _data(
      DateTime(2026, 12, 27),
      blocks: [shabbat],
      shabbatot: [shabbat],
      language: 'he',
      city: 'ירושלים',
    );
    final item = _items(data).single;
    expect(item[HomeWidgetKeys.title], 'פרשת שמות');
    expect(item[HomeWidgetKeys.isFast], isFalse);
    expect(item[HomeWidgetKeys.startLabel], 'הדלקת נרות');
    expect(item[HomeWidgetKeys.startTime], '16:06');
    expect(item[HomeWidgetKeys.endTime], '17:26');
    expect(item[HomeWidgetKeys.showUntil], '2027-01-02T17:26:00');
    final answer = _answer(data, HomeWidgetKeys.shabbatAnswers);
    expect(answer[HomeWidgetKeys.startText], contains('כניסת שבת בירושלים'));
    expect(answer[HomeWidgetKeys.endText], contains('17:26'));
  });

  test('shows both dates of a two-day holiday and names it for Siri', () {
    final roshHashana = _time(
      UpcomingTimeKind.holiday,
      'Rosh Hashana 5788',
      DateTime(2027, 10, 1, 17, 44),
      DateTime(2027, 10, 3, 18, 58),
    );
    final data = _data(
      DateTime(2027, 9, 28),
      blocks: [roshHashana],
      holidays: [roshHashana],
    );
    expect(_items(data).single[HomeWidgetKeys.date], 'Oct 1 – Oct 3');
    expect(
      _answer(data, HomeWidgetKeys.holidayAnswers)[HomeWidgetKeys.endText],
      'Rosh Hashana 5788 ends in Jerusalem on Sunday, October 3 at 18:58.',
    );
  });

  test('puts a fast before the Shabbat that follows it', () {
    final fast = _time(
      UpcomingTimeKind.fast,
      'Tzom Tammuz',
      DateTime(2026, 12, 29, 5, 20),
      DateTime(2026, 12, 29, 17, 5),
    );
    final data = _data(
      DateTime(2026, 12, 28),
      blocks: [shabbat],
      fasts: [fast],
    );
    final items = _items(data);
    expect(items.map((i) => i[HomeWidgetKeys.isFast]), [true, false]);
    expect(items.first[HomeWidgetKeys.startLabel], 'Fast begins');
    expect(
      _answer(data, HomeWidgetKeys.fastAnswers)[HomeWidgetKeys.startText],
      'Tzom Tammuz: the fast begins in Jerusalem on Tuesday, December 29 '
      'at 05:20.',
    );
  });

  test('shows the candle lighting during a fast on a Friday', () {
    final fast = _time(
      UpcomingTimeKind.fast,
      "Asara B'Tevet",
      DateTime(2027, 1, 1, 5, 20),
      DateTime(2027, 1, 1, 17, 5),
    );
    final data = _data(
      DateTime(2027, 1, 1, 10),
      blocks: [shabbat],
      fasts: [fast],
    );
    expect(_items(data).single[HomeWidgetKeys.title], 'פרשת שמות');
    expect(
      _answer(data, HomeWidgetKeys.fastAnswers)[HomeWidgetKeys.endText],
      contains('17:05'),
    );
  });

  test('shows the Chanukah candles only on the day they are lit', () {
    final data = _data(
      DateTime(2026, 12, 27),
      blocks: [shabbat],
      chanukah: [
        ChanukahLighting(
          title: 'Chanukah: 3 Candles',
          time: DateTime(2026, 12, 31, 17, 1),
        ),
      ],
    );
    expect(data![HomeWidgetKeys.chanukah], [
      {
        HomeWidgetKeys.title: 'Chanukah: 3 Candles',
        HomeWidgetKeys.time: '17:01',
        HomeWidgetKeys.showFrom: '2026-12-31T00:00:00',
        HomeWidgetKeys.showUntil: '2027-01-01T00:00:00',
      },
    ]);
    expect(_items(data), hasLength(1));
  });

  test('has Yom Kippur once in the widget', () {
    final yomKippur = _time(
      UpcomingTimeKind.holiday,
      'Yom Kippur',
      DateTime(2027, 10, 10, 17, 33),
      DateTime(2027, 10, 11, 18, 48),
    );
    final data = _data(
      DateTime(2027, 10, 9, 20),
      blocks: [yomKippur],
      holidays: [yomKippur],
      fasts: [yomKippur],
    );
    expect(_items(data), hasLength(1));
    expect(
      _answer(data, HomeWidgetKeys.fastAnswers)[HomeWidgetKeys.startText],
      startsWith('Yom Kippur begins'),
    );
  });
}
