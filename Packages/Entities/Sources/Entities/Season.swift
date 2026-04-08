// I am the season model for series navigation.
// I prefer straightforward IDs and counts over clever hierarchy tricks.

import Foundation

public struct Season: Identifiable, Sendable, Hashable {
    public let id: String
    public let seriesId: String
    public let name: String
    public let seasonNumber: Int
    public let episodeCount: Int?
    public let imageTags: [String: String]

    public init(
        id: String,
        seriesId: String,
        name: String,
        seasonNumber: Int,
        episodeCount: Int? = nil,
        imageTags: [String: String] = [:]
    ) {
        self.id = id
        self.seriesId = seriesId
        self.name = name
        self.seasonNumber = seasonNumber
        self.episodeCount = episodeCount
        self.imageTags = imageTags
    }
}
