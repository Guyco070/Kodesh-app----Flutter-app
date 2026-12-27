import SwiftUI
import WidgetKit

// Home Screen, Lock Screen and (iOS 26) CarPlay widget with the start
// and end of the next Shabbat, holiday or fast, from the times the app saved
// for the coming weeks.

struct ShabbatEntry: TimelineEntry {
  let date: Date
  let saved: SavedTimes?

  var item: SavedItem? { saved?.next(at: date) }

  /// "🕎 Chanukah: 3 Candles · 17:01" on the day of the lighting.
  var chanukahText: String? {
    saved?.chanukah(at: date).map { "🕎 \($0.title) · \($0.time)" }
  }

  var message: String {
    if let text = saved?.staleText, !text.isEmpty { return text }
    return SavedTimes.openAppText
  }
}

struct ShabbatProvider: TimelineProvider {
  func placeholder(in context: Context) -> ShabbatEntry {
    ShabbatEntry(date: Date(), saved: nil)
  }

  func getSnapshot(in context: Context, completion: @escaping (ShabbatEntry) -> Void) {
    completion(ShabbatEntry(date: Date(), saved: SavedTimes.load()))
  }

  /// One entry now and one at each of the next changes: the end of an item, and
  /// the start and end of each day of Chanukah. After the last one the system asks for a new timeline;
  /// the app also reloads it whenever it saves new times.
  func getTimeline(in context: Context, completion: @escaping (Timeline<ShabbatEntry>) -> Void) {
    let now = Date()
    let saved = SavedTimes.load()
    let moments =
      (saved?.items ?? []).map(\.showUntil)
      + (saved?.chanukah ?? []).flatMap { [$0.showFrom, $0.showUntil] }
    let changes = Set(moments).filter { $0 > now }.sorted().prefix(12)
    let entries = ([now] + changes).map { ShabbatEntry(date: $0, saved: saved) }
    completion(Timeline(entries: entries, policy: changes.isEmpty ? .never : .atEnd))
  }
}

struct ShabbatWidgetView: View {
  @Environment(\.widgetFamily) private var family
  let entry: ShabbatEntry

  var body: some View {
    Group {
      switch family {
      case .accessoryInline:
        if let chanukahText = entry.chanukahText {
          Text(chanukahText)
        } else if let item = entry.item {
          Text(
            item.isFast
              ? "⏳ \(item.startTime)  🍽 \(item.endTime)"
              : "🕯 \(item.startTime)  ✨ \(item.endTime)")
        } else {
          Text(entry.message)
        }
      case .accessoryRectangular:
        if let item = entry.item {
          VStack(alignment: .leading, spacing: 2) {
            Text(entry.chanukahText ?? item.title).font(.headline).lineLimit(1)
            Text("\(item.startLabel) \(item.startTime)").lineLimit(1)
            Text("\(item.endLabel) \(item.endTime)").lineLimit(1)
          }
          .minimumScaleFactor(0.8)
        } else {
          Text(entry.message).font(.caption)
        }
      default:
        HomeScreenView(entry: entry).modifier(TextOnBackground())
      }
    }
    .environment(
      \.layoutDirection, (entry.saved?.isRightToLeft ?? false) ? .rightToLeft : .leftToRight
    )
    .widgetBackground(
      LinearGradient(
        colors: [
          Color(red: 0.04, green: 0.17, blue: 0.44), Color(red: 0.11, green: 0.09, blue: 0.25),
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
    )
  }
}

/// The small and medium layout. CarPlay shows the small one.
struct HomeScreenView: View {
  let entry: ShabbatEntry

  var body: some View {
    if let saved = entry.saved, let item = entry.item {
      VStack(alignment: .leading, spacing: 4) {
        Text(item.title).font(.headline).lineLimit(1).minimumScaleFactor(0.7)
        // On Chanukah the day's candle lighting takes the line of the city and date.
        if let chanukahText = entry.chanukahText {
          Text(chanukahText).font(.caption.weight(.semibold)).lineLimit(1).minimumScaleFactor(0.7)
        } else {
          Text("\(saved.city) · \(item.date)")
            .font(.caption).opacity(0.8).lineLimit(1).minimumScaleFactor(0.8)
        }
        Spacer(minLength: 0)
        TimeRow(
          symbol: item.isFast ? "hourglass" : "flame.fill",
          label: item.startLabel, time: item.startTime)
        TimeRow(
          symbol: item.isFast ? "fork.knife" : "moon.stars.fill",
          label: item.endLabel, time: item.endTime)
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    } else {
      Text(entry.message)
        .font(.subheadline)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
  }
}

struct TimeRow: View {
  let symbol: String
  let label: String
  let time: String

  var body: some View {
    HStack(spacing: 6) {
      Image(systemName: symbol).font(.caption).frame(width: 16).accessibilityHidden(true)
      Text(label).font(.caption).opacity(0.85).lineLimit(1).minimumScaleFactor(0.6)
      Spacer(minLength: 2)
      Text(time).font(.title3.weight(.bold)).monospacedDigit().lineLimit(1).layoutPriority(1)
    }
    .accessibilityElement(children: .combine)
  }
}

/// White on the widget's own background; the system's text color where the
/// system removes that background (StandBy, CarPlay).
struct TextOnBackground: ViewModifier {
  func body(content: Content) -> some View {
    if #available(iOS 17.0, *) {
      content.modifier(TextOnRemovableBackground())
    } else {
      content.foregroundStyle(.white)
    }
  }
}

@available(iOS 17.0, *)
struct TextOnRemovableBackground: ViewModifier {
  @Environment(\.showsWidgetContainerBackground) private var showsBackground

  func body(content: Content) -> some View {
    content.foregroundStyle(showsBackground ? Color.white : Color.primary)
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
    .configurationDisplayName("Shabbat and holiday times")
    .description("Start and end of the coming Shabbat, holiday or fast.")
    .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular, .accessoryInline])
  }
}

@main
struct KodeshWidgetBundle: WidgetBundle {
  var body: some Widget {
    KodeshShabbatWidget()
  }
}
