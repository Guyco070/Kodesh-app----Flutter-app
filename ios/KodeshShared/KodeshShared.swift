import Foundation

/// The coming Shabbatot as the Flutter app saved them. The names match
/// ShabbatWidgetKeys in lib/helpers/shabbat_widget_data.dart.
/// Compiled into both the Runner target (Siri) and the KodeshWidget extension.
struct SavedShabbatot: Decodable {
  /// Must match HomeWidgetService.appGroupId in lib/services/home_widget_service.dart
  /// and the App Group in both targets' entitlements.
  static let appGroupId = "group.com.pressondev.kodesh"
  private static let storageKey = "kodesh_shabbatot"

  let city: String
  let language: String
  let candlesLabel: String
  let havdalahLabel: String
  let staleText: String
  let shabbatot: [SavedShabbat]

  var isRightToLeft: Bool { language == "he" }

  /// The Shabbat to show at `now`: the current one until havdalah, then the next.
  func next(at now: Date) -> SavedShabbat? {
    shabbatot.first { $0.havdalahAt > now }
  }

  /// The next Shabbat that has not started at `now`.
  func nextToStart(at now: Date) -> SavedShabbat? {
    shabbatot.first { $0.candlesAt > now }
  }

  /// What the app saved last, or nil before the app has loaded any times.
  static func load() -> SavedShabbatot? {
    guard let json = UserDefaults(suiteName: appGroupId)?.string(forKey: storageKey) else {
      return nil
    }
    // Wall-clock times ("2026-12-25T16:12:00"), read in the device's time zone.
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
    let decoder = JSONDecoder()
    decoder.dateDecodingStrategy = .formatted(formatter)
    return try? decoder.decode(SavedShabbatot.self, from: Data(json.utf8))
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

struct SavedShabbat: Decodable {
  let title: String
  let date: String
  let candlesTime: String
  let havdalahTime: String
  let candlesAt: Date
  let havdalahAt: Date
  let siriEntry: String
  let siriExit: String
}
