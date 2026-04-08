// I am the app entry point, so I keep the wiring thin and obvious.
// If I start growing teeth, the architecture already lost the plot.

import SwiftUI
import SwiftData
import Core

@main
struct MyAppApp: App {
    // I fail hard on startup, which is acceptable for now because
    // if persistence is broken, the app is dead on arrival anyway.
    let container = try! LocalStorageContainer.makeContainer()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(container)
                #if DEBUG
                .debugOverlay()
                #endif
        }
    }
}
