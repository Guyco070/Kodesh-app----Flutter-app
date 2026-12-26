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

void main() {
  setUpAll(() async {
    await initializeDateFormatting('he');
    await initializeDateFormatting('en');
  });

  final entry = DateTime(2026, 12, 25, 16, 12);
  final release = DateTime(2026, 12, 26, 17, 27);

  test('returns null when no Shabbat is ahead', () {
    final data = shabbatWidgetData(
      events: [_shabat(entry, release, parasha: 'Vayechi')],
      now: DateTime(2026, 12, 26, 18),
      cityName: 'Jerusalem',
      l: lookupAppLocalizations(const Locale('en')),
    );
    expect(data, isNull);
  });

  test('saves every key with times and the Siri answers', () {
    final data =
        shabbatWidgetData(
          events: [_shabat(entry, release, parasha: 'פרשת ויחי')],
          now: DateTime(2026, 12, 24, 9),
          cityName: 'ירושלים',
          l: lookupAppLocalizations(const Locale('he')),
        )!;
    expect(data.keys.toSet(), ShabbatWidgetKeys.all.toSet());
    expect(data[ShabbatWidgetKeys.title], 'פרשת ויחי');
    expect(data[ShabbatWidgetKeys.candlesTime], '16:12');
    expect(data[ShabbatWidgetKeys.havdalahTime], '17:27');
    expect(data[ShabbatWidgetKeys.havdalahAt], '2026-12-26T17:27:00');
    expect(data[ShabbatWidgetKeys.language], 'he');
    expect(data[ShabbatWidgetKeys.siriEntry], contains('בירושלים'));
    expect(data[ShabbatWidgetKeys.siriEntry], contains('16:12'));
    expect(data[ShabbatWidgetKeys.siriExit], contains('17:27'));
  });

  test('still offers the current Shabbat until havdalah', () {
    final data =
        shabbatWidgetData(
          events: [_shabat(entry, release)],
          now: DateTime(2026, 12, 26, 12),
          cityName: 'Jerusalem',
          l: lookupAppLocalizations(const Locale('en')),
        )!;
    expect(data[ShabbatWidgetKeys.title], 'Shabat');
    expect(
      data[ShabbatWidgetKeys.siriExit],
      'Shabbat ends in Jerusalem on Saturday, December 26 at 17:27.',
    );
  });
}
