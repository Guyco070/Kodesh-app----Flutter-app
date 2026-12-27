enum UpcomingTimeKind { shabbat, holiday, fast }

/// A Shabbat, a holiday or a fast with the times it starts and ends, as the
/// home-screen widgets and Siri use it.
class UpcomingTime {
  const UpcomingTime({
    required this.kind,
    required this.title,
    required this.start,
    required this.end,
  });

  final UpcomingTimeKind kind;
  final String title;
  final DateTime start;
  final DateTime end;
}

/// The lighting of one night's Chanukah candles.
class ChanukahLighting {
  const ChanukahLighting({required this.title, required this.time});

  /// Which night it is ("Chanukah: 3 Candles").
  final String title;
  final DateTime time;
}

/// The coming Shabbatot, holidays and fasts, each list soonest first.
class UpcomingTimes {
  const UpcomingTimes({
    required this.blocks,
    required this.shabbatot,
    required this.holidays,
    required this.fasts,
    this.chanukah = const [],
  });

  /// From the first candle lighting to havdalah. A Shabbat next to a holiday,
  /// or a two-day holiday, is one block.
  final List<UpcomingTime> blocks;

  /// Every Shabbat by itself, also inside a longer block.
  final List<UpcomingTime> shabbatot;

  /// Every holiday, from its own first candle lighting to havdalah.
  final List<UpcomingTime> holidays;

  /// Every fast. Yom Kippur is here too, with the kind
  /// [UpcomingTimeKind.holiday].
  final List<UpcomingTime> fasts;

  /// The eight nights of Chanukah.
  final List<ChanukahLighting> chanukah;
}
