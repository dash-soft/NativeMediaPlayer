// I am the SwiftData container factory.
// I centralize schema setup so persistence does not get copy-pasted into app startup code.

import Foundation
import SwiftData

public final class LocalStorageContainer {
    public static func makeContainer() throws -> ModelContainer {
        // I keep one schema definition as one source of truth. Nobody needs hidden model registration.
        let schema = Schema([
            StoredUser.self,
            StoredServerConfig.self,
            StoredPlaybackProgress.self,
        ])
        // I persist to disk by default because this is app state, not preview candy.
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        return try ModelContainer(for: schema, configurations: [config])
    }
}
