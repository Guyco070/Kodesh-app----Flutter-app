import AppIntents

// Siri and Shortcuts: "When does Shabbat start / end", answered from the
// times the app saved for the coming weeks (see KodeshShared.swift), without opening the app.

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
    guard let saved = SavedShabbatot.load() else { return SavedShabbatot.openAppText }
    let now = Date()
    let answer = entry ? saved.nextToStart(at: now)?.siriEntry : saved.next(at: now)?.siriExit
    if let answer { return answer }
    return saved.staleText.isEmpty ? SavedShabbatot.openAppText : saved.staleText
  }
}

/// Apple requires the app's name in every phrase. The Hebrew, Spanish and
/// Russian phrases are in each language's AppShortcuts.strings; change both together.
@available(iOS 16.0, *)
struct KodeshShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: ShabbatStartIntent(),
      phrases: [
        "When does Shabbat start in \(.applicationName)",
        "When does Shabbat begin in \(.applicationName)",
        "Shabbat start time in \(.applicationName)",
        "Candle lighting time in \(.applicationName)",
      ],
      shortTitle: "Shabbat start time",
      systemImageName: "flame"
    )
    AppShortcut(
      intent: ShabbatEndIntent(),
      phrases: [
        "When does Shabbat end in \(.applicationName)",
        "When is Shabbat over in \(.applicationName)",
        "Shabbat end time in \(.applicationName)",
        "Havdalah time in \(.applicationName)",
      ],
      shortTitle: "Shabbat end time",
      systemImageName: "moon.stars"
    )
  }
}
