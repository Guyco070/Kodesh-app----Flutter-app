import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:kodesh_app/helpers/shabbat_widget_data.dart';
import 'package:kodesh_app/models/shabat.dart';

Shabat _shabat(DateTime entry, DateTime release, {String? parasha}) => Shabat(
  title: 'Shabat',
  parasha: parasha,
  entryDate: entry,
  releaseDate: release,
  titleOrig: null,
);

Map<String, Object>? _data(
  List<Shabat> shabbatot,
  DateTime now, {
  String language = 'en',
  String city = 'Jerusalem',
}) => shabbatWidgetData(
  shabbatot: shabbatot,
  now: now,
  cityCode: 'IL-Jerusalem|281184',
  cityName: city,
  l: lookupAppLocalizations(Locale(language)),
);

List<Map<String, String>> _saved(Map<String, Object>? data) =>
    data![ShabbatWidgetKeys.shabbatot]! as List<Map<String, String>>;

void main() {
  setUpAll(() async {
    await initializeDateFormatting('he');
    await initializeDateFormatting('en');
  });

  final first = _shabat(
    DateTime(2026, 12, 25, 16, 12),
    DateTime(2026, 12, 26, 17, 27),
    parasha: 'פרשת ויחי',
  );
  final second = _shabat(
    DateTime(2027, 1, 1, 16, 6),
    DateTime(2027, 1, 2, 17, 26),
  );

  test('returns null when no Shabbat is ahead', () {
    expect(_data([first], DateTime(2026, 12, 26, 18)), isNull);
  });

  test('saves the times and the Siri answers in the app language', () {
    final data = _data(
      [first],
      DateTime(2026, 12, 24, 9),
      language: 'he',
      city: 'ירושלים',
    );
    expect(data![ShabbatWidgetKeys.language], 'he');
    expect(data[ShabbatWidgetKeys.city], 'ירושלים');
    final saved = _saved(data).single;
    expect(saved[ShabbatWidgetKeys.title], 'פרשת ויחי');
    expect(saved[ShabbatWidgetKeys.candlesTime], '16:12');
    expect(saved[ShabbatWidgetKeys.havdalahTime], '17:27');
    expect(saved[ShabbatWidgetKeys.havdalahAt], '2026-12-26T17:27:00');
    expect(saved[ShabbatWidgetKeys.siriEntry], contains('בירושלים'));
    expect(saved[ShabbatWidgetKeys.siriEntry], contains('16:12'));
    expect(saved[ShabbatWidgetKeys.siriExit], contains('17:27'));
  });

  test('keeps the current Shabbat until havdalah, soonest first', () {
    final saved = _saved(_data([second, first], DateTime(2026, 12, 26, 12)));
    expect(saved.map((s) => s[ShabbatWidgetKeys.candlesTime]), [
      '16:12',
      '16:06',
    ]);
  });

  test('drops a Shabbat that is over and names one without a parasha', () {
    final saved = _saved(_data([first, second], DateTime(2026, 12, 27))).single;
    expect(saved[ShabbatWidgetKeys.title], 'Shabat');
    expect(
      saved[ShabbatWidgetKeys.siriExit],
      'Shabbat ends in Jerusalem on Saturday, January 2 at 17:26.',
    );
  });
}
