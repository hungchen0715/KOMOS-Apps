import SwiftUI
import UIKit

@main
struct HSAD_KOMOSApp: App {
    init() {
        // Keep iPhone & iPad awake during live DJ / MC / VJ party sets
        UIApplication.shared.isIdleTimerDisabled = true
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}
