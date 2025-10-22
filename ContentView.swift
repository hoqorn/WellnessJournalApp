import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: JournalStore
    @EnvironmentObject var hk: HealthKitManager

    @State private var selectedDate = Date()
    @State private var entry: JournalEntry = .init(date: Date())

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Date")) {
                    DatePicker("Select Date", selection: $selectedDate, displayedComponents: .date)
                        .onChange(of: selectedDate) { _ in loadEntry() }
                }

                Section(header: Text("Health & Activity")) {
                    TextField("Sleep Hours", value: $entry.sleepHours, format: .number)
                    TextField("HRV (ms)", value: $entry.hrvSDNNms, format: .number)
                    TextField("Steps", text: Binding(get: { entry.steps.map(String.init) ?? "" }, set: { entry.steps = Int($0) }))
                    TextField("Walk", text: Binding($entry.walk, replacingNilWith: ""))
                    TextField("Running", text: Binding($entry.running, replacingNilWith: ""))
                    TextField("Workout", text: Binding($entry.workout, replacingNilWith: ""))
                }

                Section(header: Text("Meals")) {
                    TextField("Breakfast", text: Binding($entry.breakfast, replacingNilWith: ""))
                    TextField("Lunch", text: Binding($entry.lunch, replacingNilWith: ""))
                    TextField("Dinner", text: Binding($entry.dinner, replacingNilWith: ""))
                    TextField("Weight", text: Binding($entry.weight, replacingNilWith: ""))
                }

                Section(header: Text("Wellness")) {
                    TextField("Stress Level", text: Binding($entry.stressLevel, replacingNilWith: ""))
                    TextField("Energy", text: Binding($entry.energy, replacingNilWith: ""))
                    TextField("Focus", text: Binding($entry.focus, replacingNilWith: ""))
                    TextField("Mood", text: Binding($entry.mood, replacingNilWith: ""))
                }

                Section(header: Text("Notes")) {
                    TextEditor(text: Binding($entry.notes, replacingNilWith: ""))
                        .frame(height: 100)
                }

                Button("Save Entry") {
                    store.upsert(entry)
                }
            }
            .navigationTitle("Wellness Journal")
            .onAppear { loadEntry() }
        }
    }

    private func loadEntry() {
        entry = store.entry(for: selectedDate)
    }
}
