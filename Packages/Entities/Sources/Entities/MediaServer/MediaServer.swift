// I define a saved media server.
// I represent the durable identity of a server connection, so I stay stable and boring.

import Foundation

public struct MediaServer: Codable, Hashable, Identifiable {
    public let id: UUID
    public var mediaServerURL: URL
    public var username: String
    public var mediaServerType: MediaServerType

    public init(
        id: UUID = UUID(),
        mediaServerURL: URL,
        username: String,
        mediaServerType: MediaServerType
    ) {
        self.id = id
        self.mediaServerURL = mediaServerURL
        self.username = username
        self.mediaServerType = mediaServerType
    }

    public var keychainAccount: String {
        // I already have a unique UUID. I do not need to get cute here.
        "\(id.uuidString)"
    }
}
