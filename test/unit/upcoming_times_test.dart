import 'package:flutter_test/flutter_test.dart';
import 'package:kodesh_app/helpers/upcoming_times.dart';
import 'package:kodesh_app/models/upcoming_time.dart';

// Items in the shape Hebcal returns them, with times for Jerusalem.
Map<String, dynamic> _candles(String date, {String? memo}) => {
  'category': 'candles',
  'title': 'Candle lighting',
  'date': date,
  if (memo != null) 'memo': memo,
};

Map<String, dynamic> _havdalah(String date) => {
  'category': 'havdalah',
  'title': 'Havdalah',
  'date': date,
};

Map<String, dynamic> _parasha(String date, String title) => {
  'category': 'parashat',
  'title': title,
  'date': date,
};

Map<String, dynamic> _day(
  String date,
  String title,
  String hebrew, {
  String subcat = 'major',
  bool yomTov = false,
}) => {
  'category': 'holiday',
  'subcat': subcat,
  'title': title,
  'hebrew': hebrew,
  'date': date,
  if (yomTov) 'yomtov': true,
};

Map<String, dynamic> _fastTime(String date, {required bool begins}) => {
  'category': 'zmanim',
  'subcat': 'fast',
  'title': begins ? 'Fast begins' : 'Fast ends',
  'hebrew': begins ? 'תחילת הצום' : 'סיום הצום',
  'date': date,
};

void main() {
  test('reads each Shabbat, keeping the city wall-clock time', () {
    final times = upcomingTimes([
      _candles('2027-01-01T16:06:00+02:00'),
      _parasha('2027-01-02', 'Shemot'),
      _havdalah('2027-01-02T17:26:00+02:00'),
      _candles('2027-01-08T16:11:00+02:00'),
      _parasha('2027-01-09', 'Vaera'),
      _havdalah('2027-01-09T17:32:00+02:00'),
    ]);
    expect(times.blocks.map((b) => b.title), ['Shemot', 'Vaera']);
    expect(times.shabbatot, hasLength(2));
    expect(times.holidays, isEmpty);
    expect(times.blocks.first.start, DateTime(2027, 1, 1, 16, 6));
    expect(times.blocks.first.end, DateTime(2027, 1, 2, 17, 26));
  });

  test('includes Shabbat Chol HaMoed, which has no weekly parasha', () {
    final times = upcomingTimes([
      _candles('2027-04-23T18:33:00+03:00', memo: 'Shabbat Chol HaMoed'),
      _day('2027-04-24', "Pesach III (CH''M)", 'פסח ג׳ (חוה״מ)'),
      _havdalah('2027-04-24T19:52:00+03:00'),
    ]);
    expect(times.blocks.single.title, 'Shabbat Chol HaMoed');
    expect(times.shabbatot, hasLength(1));
    expect(times.holidays, isEmpty);
  });

  test('reads a midweek holiday and leaves out Ta\'anit Bechorot', () {
    final times = upcomingTimes([
      _fastTime('2027-04-21T04:48:00+03:00', begins: true),
      _day('2027-04-21', "Ta'anit Bechorot", 'תענית בכורות', subcat: 'fast'),
      _day('2027-04-21', 'Erev Pesach', 'ערב פסח'),
      _candles('2027-04-21T18:31:00+03:00', memo: 'Erev Pesach'),
      _day('2027-04-22', 'Pesach I', 'פסח א׳', yomTov: true),
      _havdalah('2027-04-22T19:51:00+03:00'),
    ]);
    expect(times.blocks.single.title, 'Pesach');
    expect(times.blocks.single.kind, UpcomingTimeKind.holiday);
    expect(times.holidays.single.start, DateTime(2027, 4, 21, 18, 31));
    expect(times.shabbatot, isEmpty);
    expect(times.fasts, isEmpty);
  });

  test('joins a holiday and the Shabbat after it into one block', () {
    final times = upcomingTimes([
      _candles('2027-06-10T19:04:00+03:00', memo: 'Erev Shavuot'),
      _day('2027-06-11', 'Shavuot', 'שבועות', yomTov: true),
      _candles('2027-06-11T19:04:00+03:00', memo: 'Shavuot'),
      _parasha('2027-06-12', 'Nasso'),
      _havdalah('2027-06-12T20:27:00+03:00'),
    ]);
    final block = times.blocks.single;
    expect(block.title, 'Shavuot · Nasso');
    expect(block.start, DateTime(2027, 6, 10, 19, 4));
    expect(block.end, DateTime(2027, 6, 12, 20, 27));
    expect(times.shabbatot.single.start, DateTime(2027, 6, 11, 19, 4));
  });

  test('joins Shabbat and the holiday after it, each with its own start', () {
    final times = upcomingTimes([
      _candles('2025-04-11T19:13:00-04:00'),
      _parasha('2025-04-12', 'Tzav'),
      _candles('2025-04-12T20:15:00-04:00', memo: 'Erev Pesach'),
      _day('2025-04-13', 'Pesach I', 'פסח א׳', yomTov: true),
      _candles('2025-04-13T20:16:00-04:00', memo: 'Pesach I'),
      _day('2025-04-14', 'Pesach II', 'פסח ב׳', yomTov: true),
      _havdalah('2025-04-14T20:17:00-04:00'),
    ]);
    expect(times.blocks.single.title, 'Tzav · Pesach');
    expect(times.shabbatot.single.end, DateTime(2025, 4, 12, 20, 15));
    expect(times.holidays.single.start, DateTime(2025, 4, 12, 20, 15));
    expect(times.holidays.single.end, DateTime(2025, 4, 14, 20, 17));
  });

  test('reads fasts, with Tisha B\'Av from the evening before', () {
    final times = upcomingTimes([
      _fastTime('2027-07-22T04:25:00+03:00', begins: true),
      _day('2027-07-22', 'Tzom Tammuz', 'צום י״ז בתמוז', subcat: 'fast'),
      _fastTime('2027-07-22T19:58:00+03:00', begins: false),
      _day('2027-08-11', "Erev Tish'a B'Av", 'ערב תשעה באב'),
      _fastTime('2027-08-11T19:27:00+03:00', begins: true),
      _day('2027-08-12', "Tish'a B'Av", 'תשעה באב'),
      _fastTime('2027-08-12T19:54:00+03:00', begins: false),
    ]);
    expect(times.fasts.map((f) => f.title), ['Tzom Tammuz', "Tish'a B'Av"]);
    expect(times.fasts.last.start, DateTime(2027, 8, 11, 19, 27));
    expect(times.fasts.last.end, DateTime(2027, 8, 12, 19, 54));
  });

  test('reads a fast postponed to Sunday, which begins on Shabbat', () {
    final times = upcomingTimes([
      _candles('2022-08-05T18:52:00+03:00'),
      _parasha('2022-08-06', 'דברים'),
      _day('2022-08-06', 'ערב תשעה באב', 'ערב תשעה באב'),
      _fastTime('2022-08-06T19:32:00+03:00', begins: true),
      _havdalah('2022-08-06T20:11:00+03:00'),
      _day('2022-08-07', '(תשעה באב (נדחה', '(תשעה באב (נדחה'),
      _fastTime('2022-08-07T19:59:00+03:00', begins: false),
    ]);
    expect(times.fasts.single.title, 'תשעה באב נדחה');
    expect(times.fasts.single.start, DateTime(2022, 8, 6, 19, 32));
    expect(times.blocks.single.end, DateTime(2022, 8, 6, 20, 11));
  });

  test('has Yom Kippur both as a holiday and as a fast', () {
    final times = upcomingTimes([
      _day('2027-10-10', 'Erev Yom Kippur', 'ערב יום כיפור'),
      _candles('2027-10-10T17:33:00+03:00', memo: 'Erev Yom Kippur'),
      _day('2027-10-11', 'Yom Kippur', 'יום כיפור', yomTov: true),
      _havdalah('2027-10-11T18:48:00+03:00'),
    ]);
    expect(times.holidays.single.title, 'Yom Kippur');
    expect(times.fasts.single.kind, UpcomingTimeKind.holiday);
  });

  test('reads the Chanukah lighting times next to Shabbat', () {
    final times = upcomingTimes([
      _day(
        '2027-12-31T16:05:00+02:00',
        'Chanukah: 8 Candles',
        'חנוכה: ח׳ נרות',
      ),
      _candles('2027-12-31T16:05:00+02:00'),
      _parasha('2028-01-01', 'Miketz'),
      _day('2028-01-01', 'Chanukah: 8th Day', 'חנוכה: יום ח׳'),
      _havdalah('2028-01-01T17:26:00+02:00'),
    ]);
    expect(times.chanukah.single.title, 'Chanukah: 8 Candles');
    expect(times.chanukah.single.time, DateTime(2027, 12, 31, 16, 5));
    expect(times.blocks.single.title, 'Miketz');
    expect(times.holidays, isEmpty);
  });

  test('skips candles whose havdalah is not in the response', () {
    final times = upcomingTimes([
      _havdalah('2027-04-22T19:50:00+03:00'),
      _candles('2027-04-23T18:33:00+03:00'),
    ]);
    expect(times.blocks, isEmpty);
  });
}
