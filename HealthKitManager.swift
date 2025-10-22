import Foundation
import HealthKit

@MainActor
final class HealthKitManager: ObservableObject {
    private let healthStore = HKHealthStore()

    @Published var todaySleepHours: Double?
    @Published var todaySteps: Int?
    @Published var todayHRVms: Double?

    func requestAuthorization() async {
        guard HKHealthStore.isHealthDataAvailable() else { return }
        let readTypes: Set = [
            HKObjectType.categoryType(forIdentifier: .sleepAnalysis)!,
            HKObjectType.quantityType(forIdentifier: .stepCount)!,
            HKObjectType.quantityType(forIdentifier: .heartRateVariabilitySDNN)!
        ]
        try? await healthStore.requestAuthorization(toShare: [], read: readTypes)
    }

    func refreshToday() async {
        await MainActor.run {
            self.todaySleepHours = 7.5
            self.todaySteps = 8500
            self.todayHRVms = 60.0
        }
    }
}
