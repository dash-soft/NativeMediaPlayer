// I am a named collection of media items.
// The app only needs my shape, not a dissertation on what a box set means.

import Foundation

public struct MediaCollection: Identifiable, Sendable, Hashable {
    public let id: String
    public let name: String
    public let itemsCount: Int?

    public init(
        id: String,
        name: String,
        itemsCount: Int? = nil
    ) {
        self.id = id
        self.name = name
        self.itemsCount = itemsCount
    }
}
