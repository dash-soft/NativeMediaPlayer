// I am the Jellyfin auth adapter stub.
// I conform now so the architecture can move before the networking lands.

import Foundation
import Entities

public struct JellyfinAuthAdapter: AuthPort, Sendable {
    private let client: JellyfinClient

    public init(client: JellyfinClient) {
        self.client = client
    }

    public func login(serverURL: String, username: String, password: String) async throws -> User {
        throw AdapterError.notImplemented
    }

    public func logout() async throws {
        throw AdapterError.notImplemented
    }
}
