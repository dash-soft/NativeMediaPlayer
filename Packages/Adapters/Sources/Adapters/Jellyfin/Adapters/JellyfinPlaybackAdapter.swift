// I am the Jellyfin playback adapter stub.
// I would rather fail explicitly than fake playback and lie to every caller.

import Foundation
import Entities

public struct JellyfinPlaybackAdapter: PlaybackPort, Sendable {
    private let client: JellyfinClient

    public init(client: JellyfinClient) {
        self.client = client
    }

    public func startPlayback(itemId: String) async throws -> PlaybackSession {
        throw AdapterError.notImplemented
    }

    public func reportProgress(_ progress: PlaybackProgress) async throws {
        throw AdapterError.notImplemented
    }

    public func stopPlayback(itemId: String) async throws {
        throw AdapterError.notImplemented
    }
}
