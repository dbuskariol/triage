import Foundation
import Observation
import Sparkle

enum AppUpdateCheckInterval: TimeInterval, CaseIterable, Identifiable {
    case daily = 86_400
    case weekly = 604_800

    var id: Self { self }
    var title: String { self == .daily ? "Daily" : "Weekly" }
}

@MainActor
@Observable
final class SoftwareUpdateController {
    @ObservationIgnored private let updaterController: SPUStandardUpdaterController
    private(set) var automaticallyChecksForUpdates: Bool
    private(set) var automaticallyDownloadsUpdates: Bool
    private(set) var updateCheckInterval: AppUpdateCheckInterval

    /// Fixture launches construct the controller only to satisfy the shared
    /// SwiftUI environment; they must not start Sparkle's updater or its
    /// automatic update schedule.
    init(startingUpdater: Bool = true) {
        let controller = SPUStandardUpdaterController(
            startingUpdater: startingUpdater,
            updaterDelegate: nil,
            userDriverDelegate: nil
        )
        updaterController = controller
        automaticallyChecksForUpdates = controller.updater.automaticallyChecksForUpdates
        automaticallyDownloadsUpdates = controller.updater.automaticallyDownloadsUpdates
        updateCheckInterval = AppUpdateCheckInterval(rawValue: controller.updater.updateCheckInterval) ?? .daily
    }

    var canCheckForUpdates: Bool { updaterController.updater.canCheckForUpdates }
    var lastUpdateCheckDate: Date? { updaterController.updater.lastUpdateCheckDate }
    var allowsAutomaticUpdates: Bool { updaterController.updater.allowsAutomaticUpdates }

    func setAutomaticallyChecksForUpdates(_ enabled: Bool) {
        updaterController.updater.automaticallyChecksForUpdates = enabled
        automaticallyChecksForUpdates = enabled
    }

    func setAutomaticallyDownloadsUpdates(_ enabled: Bool) {
        updaterController.updater.automaticallyDownloadsUpdates = enabled
        automaticallyDownloadsUpdates = enabled
    }

    func setUpdateCheckInterval(_ interval: AppUpdateCheckInterval) {
        updaterController.updater.updateCheckInterval = interval.rawValue
        updateCheckInterval = interval
    }

    func checkForUpdates() {
        updaterController.checkForUpdates(nil)
    }
}
