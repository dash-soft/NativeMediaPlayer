// I am the episode model.
// I stay descriptive enough for playback and UI without marrying myself to any one backend response.

import Foundation

public struct Episode: Identifiable, Sendable, Hashable {
    public let id: String
    public let seriesId: String
    public let seasonId: String?
    public let name: String
    public let overview: String?
    public let seasonNumber: Int
    public let episodeNumber: Int
    public let runtimeTicks: Int64?
    public let imageTags: [String: String]

    public init(
        id: String,
        seriesId: String,
        seasonId: String? = nil,
        name: String,
        overview: String? = nil,
        seasonNumber: Int,
        episodeNumber: Int,
        runtimeTicks: Int64? = nil,
        imageTags: [String: String] = [:]
    ) {
        self.id = id
        self.seriesId = seriesId
        self.seasonId = seasonId
        self.name = name
        self.overview = overview
        self.seasonNumber = seasonNumber
        self.episodeNumber = episodeNumber
        self.runtimeTicks = runtimeTicks
        self.imageTags = imageTags
    }
}
