# Home-screen widgets, CarPlay, Android Auto and Siri — Design

Date: 2026-12-26, updated 2026-12-27

## Goal

- A home-screen widget on Android and iPhone with the coming Shabbat's candle
  lighting and havdalah, the parasha, the city and the date.
- The same widget on the car screen: CarPlay (iOS 26) and Android Auto.
- Ask Siri when Shabbat starts or ends and hear the answer without opening the app.

## Limits set by the platforms

- **CarPlay:** iOS 26 shows an app's small iPhone widget. No CarPlay entitlement is needed.
- **Android Auto:** Google announced car widgets at I/O 2026. In December 2026 they
  have not reached most drivers, and test builds require Android 17. They show
  ordinary phone widgets, marking large ones as too big, so ours is 2x2 by default
  with a compact layout. Google recommends Jetpack Glance; ours uses RemoteViews.
  Check it in a car (or the Desktop Head Unit) once the feature is out.
- **Siri:** Apple requires the app's name in every built-in phrase
  ("מתי כניסת שבת בקודש"). Without the name, the user makes a shortcut in the
  Shortcuts app from the action "זמן כניסת שבת" and names it "מתי כניסת שבת".
- **Voice on Android:** no supported way for an app to answer a custom spoken question.
- **Holidays:** only Shabbat for now. A Shabbat of Chol HaMoed or Yom Tov is included.

## Data flow

1. After every successful events fetch, `Events` calls `HomeWidgetService.refresh()`.
   Once a day, or when the city or the language changes, it fetches the next 12 weeks
   from Hebcal's `/hebcal` API (`M=on` gives the same times as `/shabbat`).
2. `upcomingShabbatot()` pairs each Friday candle lighting with the havdalah after it.
   `shabbatWidgetData()` turns them into JSON with ready-made text in the app's language.
3. `home_widget` saves the JSON under one key, `kodesh_shabbatot` (Android
   SharedPreferences; iOS App Group `group.com.pressondev.kodesh`), and redraws the widgets.
4. `SavedShabbatot.kt` and `KodeshShared.swift` read it. The widgets move on to the next
   Shabbat after havdalah by themselves. Only after 12 weeks without opening the app do
   they ask the user to open it.

## Files

| Platform | File |
|---|---|
| Flutter | `lib/helpers/upcoming_shabbatot.dart`, `lib/helpers/shabbat_widget_data.dart`, `lib/services/home_widget_service.dart`, hook in `lib/providers/events.dart` |
| Android | `ShabbatWidgetProvider.kt`, `SavedShabbatot.kt`, `res/layout/shabbat_widget.xml` and `shabbat_widget_compact.xml`, `res/xml/shabbat_widget_info.xml` |
| iOS widget | `ios/KodeshWidget/` (target `KodeshWidget`, iOS 16+) |
| iOS shared | `ios/KodeshShared/KodeshShared.swift` (in both targets) |
| Siri | `ios/Runner/ShabbatIntents.swift`, `ios/Runner/{he,es,ru}.lproj/` |

The app's minimum iOS version is now 14 (`home_widget` needs it).

## Manual setup on the Mac (once)

The widget target, files, entitlements and languages are already in the Xcode project.

1. `flutter pub get`, then `open ios/Runner.xcworkspace`.
2. Signing & Capabilities: choose the same Team for **Runner** and for **KodeshWidget**.
   Xcode registers the App Group `group.com.pressondev.kodesh`; if it shows an error,
   tick the group in both targets.

Android needs no setup.

## Testing

- Unit: `test/unit/upcoming_shabbatot_test.dart`, `test/unit/shabbat_widget_data_test.dart`.
- `.github/workflows/native-build.yml` compiles both apps and checks that the widget and
  the Siri shortcuts are inside the iOS app.
- On devices (not covered by CI): open the app once, add the widget, switch language and
  city; CarPlay in light and dark; Siri in Hebrew.
