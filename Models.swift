import Foundation

struct JournalEntry: Identifiable, Codable {
    var id: UUID = .init()
    var date: Date
    var sleepHours: Double?
    var hrvSDNNms: Double?
    var steps: Int?
    var walk: String?
    var running: String?
    var workout: String?
    var breakfast: String?
    var lunch: String?
    var dinner: String?
    var weight: String?
    var stressLevel: String?
    var energy: String?
    var focus: String?
    var mood: String?
    var highlights: String?
    var notes: String?
    var reflection: String?
}

final class JournalStore: ObservableObject {
    @Published var entries: [JournalEntry] = [] {
        didSet { save() }
    }

    private let fileName = "journal.json"

    init() { load() }

    func entry(for date: Date) -> JournalEntry {
        if let idx = entries.firstIndex(where: { Calendar.current.isDate($0.date, inSameDayAs: date) }) {
            return entries[idx]
        } else {
            let e = JournalEntry(date: date)
            entries.append(e)
            return e
        }
    }

    func upsert(_ entry: JournalEntry) {
        if let idx = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[idx] = entry
        } else if let idx = entries.firstIndex(where: { Calendar.current.isDate($0.date, inSameDayAs: entry.date) }) {
            entries[idx] = entry
        } else {
            entries.append(entry)
        }
    }

    private func url() -> URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return docs.appendingPathComponent(fileName)
    }

    private func load() {
        do {
            let data = try Data(contentsOf: url())
            let decoded = try JSONDecoder().decode([JournalEntry].self, from: data)
            self.entries = decoded.sorted { $0.date < $1.date }
        } catch {
            self.entries = []
        }
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(entries)
            try data.write(to: url(), options: .atomic)
        } catch {
            print("Save error: \(error)")
        }
    }
}
