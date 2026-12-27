import 'package:kodesh_app/models/shabat.dart';
import 'package:kodesh_app/providers/events.dart';

/// Builds one [Shabat] per week from the `items` of a Hebcal `/hebcal`
/// response that spans several weeks.
///
/// Unlike [Events.getEventsItemsFromMap] this starts from Friday's candle
/// lighting and not from the parasha, so a Shabbat without a weekly parasha
/// (Chol HaMoed or Yom Tov) is included. The candle lighting `memo` names the
/// parasha or the special Shabbat.
List<Shabat> upcomingShabbatot(List<dynamic> items) {
  DateTime? dateOf(Map<String, dynamic> item) => DateTime.tryParse(
    Events.getDateWithoutTime(item['date'] as String? ?? ''),
  );

  final shabbatot = <Shabat>[];
  for (var i = 0; i < items.length; i++) {
    final candles = items[i] as Map<String, dynamic>;
    if (candles['category'] != 'candles') continue;
    final entry = dateOf(candles);
    if (entry == null || entry.weekday != DateTime.friday) continue;

    for (final next in items.skip(i + 1).cast<Map<String, dynamic>>()) {
      final category = next['category'];
      // When Yom Tov follows Shabbat, its candles are lit when Shabbat ends.
      if (category != 'havdalah' && category != 'candles') continue;
      final release = dateOf(next);
      if (release != null) {
        shabbatot.add(
          Shabat(
            title: 'Shabat',
            parasha: candles['memo'] as String?,
            entryDate: entry,
            releaseDate: release,
            titleOrig: null,
          ),
        );
      }
      break;
    }
  }
  return shabbatot;
}
