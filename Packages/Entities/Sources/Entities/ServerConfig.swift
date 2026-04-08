// I am the connection config for a media server.
// I keep auth and routing inputs together so adapters are not guessing what they need.

import Foundation

public struct ServerConfig: Sendable, Hashable {
    public let baseURL: String
    public let accessToken: String
    public let userId: String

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
