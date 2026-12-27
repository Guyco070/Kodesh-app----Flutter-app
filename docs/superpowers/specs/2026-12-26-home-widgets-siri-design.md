# Home-screen widgets, CarPlay, Android Auto and Siri — Design

Date: 2026-12-26, updated 2026-12-27

## Goal

- A home-screen widget on Android and iPhone with the start and end of the coming
  Shabbat, holiday or fast, its name, the city and the date.
- The same widget on the car screen: CarPlay (iOS 26) and Android Auto.
- Ask Siri when Shabbat, the holiday or the fast starts or ends and hear the answer without opening the app.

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

## Which days

- Shabbat, and holidays with candle lighting and havdalah. Purim has no
  start and end, so it stays in the app only.
- On each day of Chanukah, from midnight to midnight, the widget shows which candle it is
  and the lighting time, in place of the city and date. The next Shabbat, holiday or fast
  stays below it.
- A Shabbat next to a holiday, or a two-day holiday, is one item in the widget, from the
  first candle lighting to havdalah, with both dates. Siri answers for Shabbat and for
  the holiday separately.
- Fasts from Hebcal: the minor fasts from dawn, Tisha B'Av from the evening before. Yom
  Kippur is a holiday in the widget and answers both the holiday and the fast question.
- Ta'anit Bechorot is left out: it is only for the firstborn and would hide the candle
  lighting of Pesach.
- When a fast runs into Shabbat (10 Tevet on a Friday), the widget moves on to Shabbat
  when the fast begins. Siri still says when the fast ends.

## Data flow

1. After every successful events fetch, `Events` calls `HomeWidgetService.refresh()`.
   Once a day, or when the city or the language changes, it fetches the next 40 weeks
   (the longest time between two holidays is about half a year)
   from Hebcal's `/hebcal` API (`M=on` gives the same times as `/shabbat`).
2. `upcomingTimes()` reads the Shabbatot, holidays and fasts.
   `homeWidgetData()` turns them into JSON with ready-made text in the app's language.
3. `home_widget` saves the JSON under one key, `kodesh_times` (Android
   SharedPreferences; iOS App Group `group.com.pressondev.kodesh`), and redraws the widgets.
4. `SavedTimes.kt` and `KodeshShared.swift` read it. The widgets move on to the
   next item by themselves. Only after 40 weeks without opening the app do
   they ask the user to open it.

## Files

| Platform | File |
|---|---|
| Flutter | `lib/models/upcoming_time.dart`, `lib/helpers/upcoming_times.dart`, `lib/helpers/home_widget_data.dart`, `lib/services/home_widget_service.dart`, hook in `lib/providers/events.dart` |
| Android | `ShabbatWidgetProvider.kt`, `SavedTimes.kt`, `res/layout/shabbat_widget.xml` and `shabbat_widget_compact.xml`, `res/xml/shabbat_widget_info.xml` |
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

- Unit: `test/unit/upcoming_times_test.dart`, `test/unit/home_widget_data_test.dart`.
- `.github/workflows/native-build.yml` compiles both apps and checks that the widget and
  the Siri shortcuts are inside the iOS app.
- On devices (not covered by CI): open the app once, add the widget, switch language and
  city; CarPlay in light and dark; Siri in Hebrew.
