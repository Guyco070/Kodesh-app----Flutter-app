import Foundation

/// The next Shabbat as the Flutter app saved it (lib/helpers/shabbat_widget_data.dart).
/// Shared by the Runner target (Siri) and the KodeshWidget extension: add this
/// file to both targets in Xcode.
struct SavedShabbat {
  /// Must match HomeWidgetService.appGroupId in lib/services/home_widget_service.dart
  /// and the App Group enabled on both targets.
  static let appGroupId = "group.com.pressondev.kodesh"

  let title: String
  let city: String
  let candlesLabel: String
  let havdalahLabel: String
  let candlesTime: String
  let havdalahTime: String
  let candlesAt: Date?
  let havdalahAt: Date?
  let siriEntry: String
  let siriExit: String
  let staleText: String
  let language: String

  var isRightToLeft: Bool { language == "he" }

  /// Havdalah has passed: the saved times are of a Shabbat that is over.
  func isOver(at now: Date = Date()) -> Bool {
    guard let havdalahAt else { return true }
    return havdalahAt <= now
  }

  /// What the app saved last, or nil before the app has loaded any times.
  static func load() -> SavedShabbat? {
    guard let defaults = UserDefaults(suiteName: appGroupId),
          let candlesTime = defaults.string(forKey: "shabbat_candles_time")
    else { return nil }
    func text(_ key: String) -> String { defaults.string(forKey: key) ?? "" }
    return SavedShabbat(
      title: text("shabbat_title"),
      city: text("shabbat_city"),
      candlesLabel: text("shabbat_candles_label"),
      havdalahLabel: text("shabbat_havdalah_label"),
      candlesTime: candlesTime,
      havdalahTime: text("shabbat_havdalah_time"),
      candlesAt: parseWallClock(defaults.string(forKey: "shabbat_candles_at")),
      havdalahAt: parseWallClock(defaults.string(forKey: "shabbat_havdalah_at")),
      siriEntry: text("shabbat_siri_entry"),
      siriExit: text("shabbat_siri_exit"),
      staleText: text("shabbat_stale_text"),
      language: text("shabbat_language")
    )
  }

  /// Reads "2026-12-25T16:12:00" as a time in the device's time zone.
  private static func parseWallClock(_ value: String?) -> Date? {
    guard let value else { return nil }
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.timeZone = .current
    formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
    return formatter.date(from: value)
  }

  /// Said or shown when nothing usable is saved, in the device language.
  static var openAppText: String {
    switch Locale.preferredLanguages.first?.prefix(2) {
    case "he": return "פתחו את קודש כדי לטעון את זמני השבת"
    case "es": return "Abre Kodesh para cargar los horarios de Shabat"
    case "ru": return "Откройте Kodesh, чтобы загрузить время Шаббата"
    default: return "Open Kodesh to load the Shabbat times"
    }
  }
}
