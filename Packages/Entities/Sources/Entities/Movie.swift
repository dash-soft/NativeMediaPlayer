// I am the detailed movie model.
// I wrap the shared item core with movie-specific data and nothing more.

import Foundation

public struct Movie: Identifiable, Sendable, Hashable {
    public let base: MediaItem
    public let runtimeTicks: Int64?
    public let genres: [String]
    public let studios: [String]
    public let communityRating: Float?
    public let officialRating: String?

    public var id: String { base.id }

    public init(
        base: MediaItem,
        runtimeTicks: Int64? = nil,
        genres: [String] = [],
        studios: [String] = [],
        communityRating: Float? = nil,
        officialRating: String? = nil
    ) {
        self.base = base
        self.runtimeTicks = runtimeTicks
        self.genres = genres
        self.studios = studios
        self.communityRating = communityRating
        self.officialRating = officialRating
    }
}
