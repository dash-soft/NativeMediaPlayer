// I store the persisted user record.
// I keep minimal fields for a clear purpose instead of becoming an accidental second domain model.

import Foundation
import SwiftData

@Model
public final class StoredUser {
    public var userId: String
    public var name: String
    public var serverURL: String

    public init(
        userId: String,
        name: String,
        serverURL: String
    ) {
        self.userId = userId
        self.name = name
        self.serverURL = serverURL
    }
}
