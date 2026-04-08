// I am the Jellyfin client shell.
// Right now I just carry config, which is fine. Do not bolt networking onto random call sites.

import Foundation
import Entities

public final class JellyfinClient: Sendable {
    public let serverConfig: ServerConfig

    public init(serverConfig: ServerConfig) {
        self.serverConfig = serverConfig
    }
}
