import AppIntents

// Siri and Shortcuts: "When does Shabbat start / end", answered from the
// times the app saved last (see KodeshShared.swift), without opening the app.

@available(iOS 16.0, *)
struct ShabbatStartIntent: AppIntent {
  static var title: LocalizedStringResource = "Shabbat start time"
  static var description = IntentDescription("Says when candle lighting is this Shabbat.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: ShabbatAnswer.text(entry: true)))
  }
}

@available(iOS 16.0, *)
struct ShabbatEndIntent: AppIntent {
  static var title: LocalizedStringResource = "Shabbat end time"
  static var description = IntentDescription("Says when havdalah is this Shabbat.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: ShabbatAnswer.text(entry: false)))
  }
}

@available(iOS 16.0, *)
enum ShabbatAnswer {
  static func text(entry: Bool) -> String {
    guard let saved = SavedShabbat.load() else { return SavedShabbat.openAppText }
    if saved.isOver() {
      return saved.staleText.isEmpty ? SavedShabbat.openAppText : saved.staleText
    }
    return entry ? saved.siriEntry : saved.siriExit
  }
}

/// Every phrase must contain the app's name. The Hebrew, Spanish and Russian
/// phrases are in AppShortcuts.strings of each language (see docs).
@available(iOS 16.0, *)
struct KodeshShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: ShabbatStartIntent(),
      phrases: [
        "When does Shabbat start in \(.applicationName)",
        "Candle lighting time in \(.applicationName)",
      ],
      shortTitle: "Shabbat start",
      systemImageName: "flame"
    )
    AppShortcut(
      intent: ShabbatEndIntent(),
      phrases: [
        "When does Shabbat end in \(.applicationName)",
        "Havdalah time in \(.applicationName)",
      ],
      shortTitle: "Shabbat end",
      systemImageName: "moon.stars"
    )
  }
}
