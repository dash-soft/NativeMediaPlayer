// I define the playback boundary for starting, updating, and stopping sessions.
// I prefer simple verbs here. Fancy abstractions can go disappoint someone else.

import Foundation

public protocol PlaybackPort {
    func startPlayback(itemId: String) async throws -> PlaybackSession
    func reportProgress(_ progress: PlaybackProgress) async throws
    func stopPlayback(itemId: String) async throws
}
