import Foundation

/// The coming Shabbatot, holidays and fasts as the Flutter app saved them. The
/// names match HomeWidgetKeys in lib/helpers/home_widget_data.dart.
/// Compiled into both the Runner target (Siri) and the KodeshWidget extension.
struct SavedTimes: Decodable {
  /// Must match HomeWidgetService.appGroupId in lib/services/home_widget_service.dart
  /// and the App Group in both targets' entitlements.
  static let appGroupId = "group.com.pressondev.kodesh"
  private static let storageKey = "kodesh_times"

  let city: String
  let language: String
  let staleText: String
  let items: [SavedItem]
  let chanukah: [SavedChanukah]
  let shabbatAnswers: [SavedAnswer]
  let holidayAnswers: [SavedAnswer]
  let fastAnswers: [SavedAnswer]

  var isRightToLeft: Bool { language == "he" }

  /// The item to show at `now`: the current one until it is over, then the next.
  func next(at now: Date) -> SavedItem? {
    items.first { $0.showUntil > now }
  }

  /// The Chanukah candles of the day of `now`, if there are any.
  func chanukah(at now: Date) -> SavedChanukah? {
    chanukah.first { $0.showFrom <= now && $0.showUntil > now }
  }

  /// What the app saved last, or nil before the app has loaded any times.
  static func load() -> SavedTimes? {
    guard let json = UserDefaults(suiteName: appGroupId)?.string(forKey: storageKey) else {
      return nil
    }
    // Wall-clock times ("2026-12-25T16:12:00"), read in the device's time zone.
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .formatted(formatter)
    return try? decoder.decode(SavedTimes.self, from: Data(json.utf8))
  }

  /// Said or shown when nothing usable is saved, in the device language.
  static var openAppText: String {
    switch Locale.preferredLanguages.first?.prefix(2) {
    case "he": return "פתחו את קודש כדי לטעון את הזמנים"
    case "es": return "Abre Kodesh para cargar los horarios"
    case "ru": return "Откройте Kodesh, чтобы загрузить время"
    default: return "Open Kodesh to load the times"
    }
  }
}

/// A Shabbat, a holiday or a fast, as the widget shows it.
struct SavedItem: Decodable {
  let isFast: Bool
  let title: String
  let date: String
  let startLabel: String
  let startTime: String
  let endLabel: String
  let endTime: String
  let showUntil: Date
}

/// One night's Chanukah candle lighting, shown on that day only.
struct SavedChanukah: Decodable {
  let title: String
  let time: String
  let showFrom: Date
  let showUntil: Date
}

/// What Siri says about one Shabbat, holiday or fast.
struct SavedAnswer: Decodable {
  let startAt: Date
  let endAt: Date
  let startText: String
  let endText: String
}
