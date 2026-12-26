# Home-screen widgets, CarPlay and Siri — Design

Date: 2026-12-26

## Goal

- A home-screen widget on Android and iPhone with the coming Shabbat's candle
  lighting and havdalah, the parasha and the city.
- The same widget in CarPlay (iOS 26 shows iPhone widgets in CarPlay).
- Ask Siri "When does Shabbat start / end in Kodesh" and hear the answer without
  opening the app.

## Non-goals and limits

- **Android Auto:** Android Auto has no third-party widgets yet. Google announced
  phone widgets for Android Auto in 2026; when they arrive, the Android widget is
  the one that would show. Nothing to build for now.
- **Voice on Android:** Google Assistant / Gemini have no supported way for an app
  to answer a custom spoken question. Not built.
- **Holidays:** only Shabbat for now. Yom Tov times can be added later with the
  same storage.
- The widget does not fetch from Hebcal itself. It shows what the app saved the
  last time it loaded this week's times. After havdalah it says
  "Open Kodesh to update the times".

## Data flow

1. `Events.fetchAndSetProducts()` loads the week (only when the shown week starts
   today) and calls `HomeWidgetService.saveShabbat()`.
2. `shabbatWidgetData()` (`lib/helpers/shabbat_widget_data.dart`, unit-tested) picks
   the next Shabbat with `shabbatCountdown()` and builds the strings: times, day,
   labels, Siri sentences and the "open the app" text, in the app's language
   (ARB keys `siriShabbatEntry`, `siriShabbatExit`, `widgetOpenAppToUpdate`).
3. The `home_widget` package writes them to the shared storage (Android
   SharedPreferences `HomeWidgetPreferences`; iOS App Group
   `group.com.pressondev.kodesh` UserDefaults) and asks the widgets to redraw.
4. Android `ShabbatWidgetProvider.kt`, the iOS `KodeshShabbatWidget.swift` and the
   Siri intents (`ShabbatIntents.swift`) read the same keys. The key names live in
   `ShabbatWidgetKeys` and are repeated in the Kotlin and Swift files.

## Files

| Platform | File |
|---|---|
| Flutter | `lib/helpers/shabbat_widget_data.dart`, `lib/services/home_widget_service.dart`, hook in `lib/providers/events.dart` |
| Android | `kotlin/.../ShabbatWidgetProvider.kt`, `res/layout/shabbat_widget.xml`, `res/xml/shabbat_widget_info.xml`, `res/drawable/shabbat_widget_background.xml`, strings in 4 languages, receiver in `AndroidManifest.xml` |
| iOS widget | `ios/KodeshWidget/KodeshShabbatWidget.swift` (new Widget Extension target) |
| iOS shared | `ios/KodeshShared/KodeshShared.swift` (in both Runner and KodeshWidget) |
| Siri | `ios/Runner/ShabbatIntents.swift`, `ios/Runner/{he,es,ru}.lproj/AppShortcuts.strings` |

## Manual setup on the Mac (Xcode)

The Widget Extension target cannot be added reliably by editing
`project.pbxproj` by hand, so these steps are done once in Xcode
(`open ios/Runner.xcworkspace`):

1. **App Group on Runner:** Runner target → Signing & Capabilities → + Capability
   → App Groups → add `group.com.pressondev.kodesh`.
2. **Widget target:** File → New → Target → Widget Extension. Product name
   `KodeshWidget`; untick "Include Live Activity" and "Include Configuration App
   Intent". When asked, activate the scheme.
3. Delete the Swift files Xcode generated in the new `KodeshWidget` group and add
   the existing `ios/KodeshWidget/KodeshShabbatWidget.swift` to the KodeshWidget
   target.
4. **App Group on KodeshWidget:** the same capability and the same group as step 1.
5. Add `ios/KodeshShared/KodeshShared.swift` to the project and tick **both**
   targets (Runner and KodeshWidget) under Target Membership.
6. Add `ios/Runner/ShabbatIntents.swift` to the Runner target.
7. **Siri phrases in other languages:** Project → Info → Localizations → add Hebrew,
   Spanish and Russian. Add the three `AppShortcuts.strings` files
   (`ios/Runner/{he,es,ru}.lproj/`) to the Runner target.
8. KodeshWidget target → General → Minimum Deployments: iOS 16.0 or later.
   Use the same Team as Runner.
9. Build and run on a device. Open the app once so it saves the times, then add
   the widget (long-press the home screen → +).

The Android widget needs no manual steps: `flutter run`, then long-press the home
screen → Widgets → Kodesh.

## Testing

- Unit: `test/unit/shabbat_widget_data_test.dart` (choice of Shabbat, keys,
  Siri text, Shabbat in progress, none ahead).
- Native code was **not compiled** where it was written (no Android SDK or Xcode
  there). It must be built and tried on devices:
  - Android: the widget shows the times; in Hebrew it is right to left; after
    havdalah (or by changing the clock) it says to open the app; tap opens the app.
  - iOS: the same, on the Home Screen and the Lock Screen; in CarPlay (iOS 26, a
    real car or the CarPlay simulator); Siri "When does Shabbat start in
    Kodesh App" and the Hebrew phrase, if Siri accepts App Shortcuts in Hebrew.
