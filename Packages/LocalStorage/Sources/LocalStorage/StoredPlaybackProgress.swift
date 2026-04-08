// I store persisted playback progress for resume support.
// I stay dumb and stable because storage types are not the place for business logic cosplay.

import Foundation
import SwiftData

@Model
public final class StoredPlaybackProgress {
    public var itemId: String
    public var positionSeconds: Double
    public var totalDurationSeconds: Double
    public var isCompleted: Bool

    public init(
        itemId: String,
        positionSeconds: Double,
        totalDurationSeconds: Double,
        isCompleted: Bool = false
    ) {
        self.itemId = itemId
        self.positionSeconds = positionSeconds
        self.totalDurationSeconds = totalDurationSeconds
        self.isCompleted = isCompleted
    }
}
