// I am the playback progress snapshot.
// I am the boring state you need if you want resume to work without making users hate you.

import Foundation

public struct PlaybackProgress: Sendable, Hashable {
    public let itemId: String
    public let positionSeconds: Double
    public let totalDurationSeconds: Double?
    public let isCompleted: Bool

    public init(
        itemId: String,
        positionSeconds: Double,
        totalDurationSeconds: Double? = nil,
        isCompleted: Bool = false
    ) {
        self.itemId = itemId
        self.positionSeconds = positionSeconds
        self.totalDurationSeconds = totalDurationSeconds
        self.isCompleted = isCompleted
    }
}
