// I store persisted server configuration.
// I keep only what the app actually needs to reconnect without ceremony.

import Foundation
import SwiftData

@Model
public final class StoredServerConfig {
    public var baseURL: String
    public var accessToken: String
    public var userId: String

    public init(
        baseURL: String,
        accessToken: String,
        userId: String
    ) {
        self.baseURL = baseURL
        self.accessToken = accessToken
        self.userId = userId
    }
}
