// I am the detailed series model.
// I carry enough data to render and navigate without becoming a dumping ground for every endpoint field.

import Foundation

public enum SeriesStatus: String, Sendable, Hashable {
    case continuing = "Continuing"
    case ended = "Ended"
    case unreleased = "Unreleased"
}

public struct Series: Identifiable, Sendable, Hashable {
    public let base: MediaItem
    public let status: SeriesStatus?
    public let seasonCount: Int?

    public var id: String { base.id }

    public init(
        base: MediaItem,
        status: SeriesStatus? = nil,
        seasonCount: Int? = nil
    ) {
        self.base = base
        self.status = status
        self.seasonCount = seasonCount
    }
}
