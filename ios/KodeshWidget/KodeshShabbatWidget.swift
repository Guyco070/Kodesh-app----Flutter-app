import SwiftUI
import WidgetKit

// Home Screen, Lock Screen and (iOS 26) CarPlay widget with the next
// Shabbat's candle lighting and havdalah, from the times the app saved last.

struct ShabbatEntry: TimelineEntry {
  let date: Date
  let shabbat: SavedShabbat?
}

struct ShabbatProvider: TimelineProvider {
  func placeholder(in context: Context) -> ShabbatEntry {
    ShabbatEntry(date: Date(), shabbat: nil)
  }

  func getSnapshot(in context: Context, completion: @escaping (ShabbatEntry) -> Void) {
    completion(ShabbatEntry(date: Date(), shabbat: SavedShabbat.load()))
  }

  /// One entry now and one at havdalah, when the widget switches to
  /// "open the app". The app reloads the timeline whenever it saves new times.
  func getTimeline(in context: Context, completion: @escaping (Timeline<ShabbatEntry>) -> Void) {
    let now = Date()
    let saved = SavedShabbat.load()
    var entries = [ShabbatEntry(date: now, shabbat: saved)]
    if let havdalah = saved?.havdalahAt, havdalah > now {
      entries.append(ShabbatEntry(date: havdalah, shabbat: saved))
    }
    completion(Timeline(entries: entries, policy: .never))
  }
}

struct ShabbatWidgetView: View {
  @Environment(\.widgetFamily) private var family
  let entry: ShabbatEntry

  private var shabbat: SavedShabbat? {
    guard let saved = entry.shabbat, !saved.isOver(at: entry.date) else { return nil }
    return saved
  }

  private var message: String {
    if let saved = entry.shabbat, !saved.staleText.isEmpty { return saved.staleText }
    return SavedShabbat.openAppText
  }

  var body: some View {
    Group {
      switch family {
      case .accessoryInline:
        if let s = shabbat {
          Text("🕯 \(s.candlesTime)  ✨ \(s.havdalahTime)")
        } else {
          Text(message)
        }
      case .accessoryRectangular:
        if let s = shabbat {
          VStack(alignment: .leading, spacing: 2) {
            Text(s.title).font(.headline).lineLimit(1)
            Text("\(s.candlesLabel) \(s.candlesTime)").lineLimit(1)
            Text("\(s.havdalahLabel) \(s.havdalahTime)").lineLimit(1)
          }
        } else {
          Text(message).font(.caption)
        }
      default:
        HomeScreenView(shabbat: shabbat, message: message)
      }
    }
    .environment(\.layoutDirection, (entry.shabbat?.isRightToLeft ?? false) ? .rightToLeft : .leftToRight)
    .widgetBackground(
      LinearGradient(
        colors: [Color(red: 0.04, green: 0.17, blue: 0.44), Color(red: 0.11, green: 0.09, blue: 0.25)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
    )
  }
}

/// The small and medium layout (also what CarPlay shows).
struct HomeScreenView: View {
  let shabbat: SavedShabbat?
  let message: String

  var body: some View {
    if let s = shabbat {
      VStack(alignment: .leading, spacing: 6) {
        Text(s.title).font(.headline).lineLimit(1).minimumScaleFactor(0.7)
        Text(s.city).font(.caption).foregroundStyle(.secondary).lineLimit(1)
        Spacer(minLength: 0)
        TimeRow(label: s.candlesLabel, time: s.candlesTime, color: Color(red: 1, green: 0.85, blue: 0.54))
        TimeRow(label: s.havdalahLabel, time: s.havdalahTime, color: Color(red: 0.61, green: 0.76, blue: 1))
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
      .foregroundStyle(.white)
    } else {
      Text(message)
        .font(.subheadline)
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
  }
}

struct TimeRow: View {
  let label: String
  let time: String
  let color: Color

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Text(label).font(.caption2).foregroundStyle(color).lineLimit(1)
      Text(time).font(.title2.weight(.bold)).monospacedDigit()
    }
  }
}

extension View {
  /// iOS 17 wants the background through containerBackground (so StandBy and
  /// CarPlay can remove it); earlier versions draw it behind the content.
  @ViewBuilder
  func widgetBackground<B: View>(_ background: B) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(for: .widget) { background }
    } else {
      self.padding().background(background)
    }
  }
}

struct KodeshShabbatWidget: Widget {
  /// Must match HomeWidgetService.iOSWidgetKind in lib/services/home_widget_service.dart.
  let kind = "KodeshShabbatWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: ShabbatProvider()) { entry in
      ShabbatWidgetView(entry: entry)
    }
    .configurationDisplayName("Shabbat times")
    .description("Candle lighting and havdalah for the coming Shabbat.")
    .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular, .accessoryInline])
  }
}

@main
struct KodeshWidgetBundle: WidgetBundle {
  var body: some Widget {
    KodeshShabbatWidget()
  }
}
