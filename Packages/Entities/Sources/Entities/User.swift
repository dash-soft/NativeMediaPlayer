// I am the authenticated user model.
// I carry just enough identity to operate the app without inventing profile-management theater.

import Foundation

public struct User: Identifiable, Sendable, Hashable {
    public let id: String
    public let name: String
    public let serverURL: String

    public init(
        id: String,
        name: String,
        serverURL: String
    ) {
        self.id = id
        self.name = name
        self.serverURL = serverURL
    }
}
