// I am the lightweight media item used in lists and search.
// I stay lean because once a base model gets fat, everything downstream gets sluggish and stupid.

import Foundation

public struct MediaItem: Identifiable, Sendable, Hashable {
    public let id: String
    public let title: String
    public let overview: String?
    public let year: Int?
    public let imageTags: [String: String]
    public let type: MediaItemType

    public init(
        id: String,
        title: String,
        overview: String? = nil,
        year: Int? = nil,
        imageTags: [String: String] = [:],
        type: MediaItemType
    ) {
        self.id = id
        self.title = title
        self.overview = overview
        self.year = year
        self.imageTags = imageTags
        self.type = type
    }
}
