import AppIntents

// Siri and Shortcuts: "When does Shabbat / the holiday / the fast start / end",
// answered from the times the app saved for the coming weeks (see
// KodeshShared.swift), without opening the app.

@available(iOS 16.0, *)
struct ShabbatStartIntent: AppIntent {
  static var title: LocalizedStringResource = "Shabbat start time"
  static var description = IntentDescription("Says when candle lighting is this Shabbat.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: SiriAnswer.start(\.shabbatAnswers)))
  }
}

@available(iOS 16.0, *)
struct ShabbatEndIntent: AppIntent {
  static var title: LocalizedStringResource = "Shabbat end time"
  static var description = IntentDescription("Says when havdalah is this Shabbat.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: SiriAnswer.end(\.shabbatAnswers)))
  }
}

@available(iOS 16.0, *)
struct HolidayStartIntent: AppIntent {
  static var title: LocalizedStringResource = "Holiday start time"
  static var description = IntentDescription("Says when the next holiday begins.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: SiriAnswer.start(\.holidayAnswers)))
  }
}

@available(iOS 16.0, *)
struct HolidayEndIntent: AppIntent {
  static var title: LocalizedStringResource = "Holiday end time"
  static var description = IntentDescription("Says when the holiday ends.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: SiriAnswer.end(\.holidayAnswers)))
  }
}

@available(iOS 16.0, *)
struct FastStartIntent: AppIntent {
  static var title: LocalizedStringResource = "Fast start time"
  static var description = IntentDescription("Says when the next fast begins.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: SiriAnswer.start(\.fastAnswers)))
  }
}

@available(iOS 16.0, *)
struct FastEndIntent: AppIntent {
  static var title: LocalizedStringResource = "Fast end time"
  static var description = IntentDescription("Says when the fast ends.")
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ProvidesDialog {
    .result(dialog: IntentDialog(stringLiteral: SiriAnswer.end(\.fastAnswers)))
  }
}

@available(iOS 16.0, *)
enum SiriAnswer {
  /// When the next one that has not started yet starts.
  static func start(_ answers: KeyPath<SavedTimes, [SavedAnswer]>) -> String {
    text { saved, now in saved[keyPath: answers].first { $0.startAt > now }?.startText }
  }

  /// When the current one, or else the next one, ends.
  static func end(_ answers: KeyPath<SavedTimes, [SavedAnswer]>) -> String {
    text { saved, now in saved[keyPath: answers].first { $0.endAt > now }?.endText }
  }

  private static func text(_ answer: (SavedTimes, Date) -> String?) -> String {
    guard let saved = SavedTimes.load() else { return SavedTimes.openAppText }
    if let answer = answer(saved, Date()) { return answer }
    return saved.staleText.isEmpty ? SavedTimes.openAppText : saved.staleText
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
    AppShortcut(
      intent: HolidayStartIntent(),
      phrases: [
        "When does the holiday start in \(.applicationName)",
        "When does the holiday begin in \(.applicationName)",
        "Holiday start time in \(.applicationName)",
      ],
      shortTitle: "Holiday start time",
      systemImageName: "sparkles"
    )
    AppShortcut(
      intent: HolidayEndIntent(),
      phrases: [
        "When does the holiday end in \(.applicationName)",
        "When is the holiday over in \(.applicationName)",
        "Holiday end time in \(.applicationName)",
      ],
      shortTitle: "Holiday end time",
      systemImageName: "moon"
    )
    AppShortcut(
      intent: FastStartIntent(),
      phrases: [
        "When does the fast start in \(.applicationName)",
        "When does the fast begin in \(.applicationName)",
        "Fast start time in \(.applicationName)",
      ],
      shortTitle: "Fast start time",
      systemImageName: "hourglass"
    )
    AppShortcut(
      intent: FastEndIntent(),
      phrases: [
        "When does the fast end in \(.applicationName)",
        "When is the fast over in \(.applicationName)",
        "Fast end time in \(.applicationName)",
      ],
      shortTitle: "Fast end time",
      systemImageName: "fork.knife"
    )
  }
}
