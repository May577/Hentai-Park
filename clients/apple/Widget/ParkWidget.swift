import WidgetKit
import SwiftUI

struct ParkWidgetEntry: TimelineEntry {
    let date: Date
}

struct ParkWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> ParkWidgetEntry {
        ParkWidgetEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (ParkWidgetEntry) -> Void) {
        completion(ParkWidgetEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ParkWidgetEntry>) -> Void) {
        completion(Timeline(entries: [ParkWidgetEntry(date: Date())], policy: .never))
    }
}

struct ParkWidgetEntryView: View {
    var entry: ParkWidgetEntry

    @ViewBuilder private var content: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("HentaiPark").font(.headline)
            Text(entry.date, style: .time).font(.caption).foregroundStyle(.secondary)
        }
    }

    var body: some View {
        if #available(iOS 17.0, *) {
            content.containerBackground(.fill.tertiary, for: .widget)
        } else {
            content.padding()
        }
    }
}

@main
struct ParkWidget: Widget {
    let kind = "ParkWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ParkWidgetProvider()) { entry in
            ParkWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("HentaiPark")
        .description("Quick glance at HentaiPark.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
