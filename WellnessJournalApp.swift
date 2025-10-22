import SwiftUI

@main
struct WellnessJournalApp: App {
    @StateObject private var store = JournalStore()
    @StateObject private var hk = HealthKitManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .environmentObject(hk)
                .task {
                    await hk.requestAuthorization()
                    await hk.refreshToday()
                }
        }
    }
}
