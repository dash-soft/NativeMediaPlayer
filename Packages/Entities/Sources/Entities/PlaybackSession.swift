// I define playback session and track metadata.
// I am the handoff between server playback info and the player-facing world.

import Foundation

public struct SubtitleTrack: Identifiable, Sendable, Hashable {
    public let index: Int
    public let language: String?
    public let displayTitle: String?
    public let codec: String?
    public let isDefault: Bool

    public var id: Int { index }

    public init(
        index: Int,
        language: String? = nil,
        displayTitle: String? = nil,
        codec: String? = nil,
        isDefault: Bool = false
    ) {
        self.index = index
        self.language = language
        self.displayTitle = displayTitle
        self.codec = codec
        self.isDefault = isDefault
    }
}

public struct AudioTrack: Identifiable, Sendable, Hashable {
    public let index: Int
    public let language: String?
    public let displayTitle: String?
    public let codec: String?
    public let channels: Int?
    public let isDefault: Bool

    public var id: Int { index }

    public init(
        index: Int,
        language: String? = nil,
        displayTitle: String? = nil,
        codec: String? = nil,
        channels: Int? = nil,
        isDefault: Bool = false
    ) {
        self.index = index
        self.language = language
        self.displayTitle = displayTitle
        self.codec = codec
        self.channels = channels
        self.isDefault = isDefault
    }
}

public struct PlaybackSession: Sendable, Hashable {
    public let itemId: String
    public let playSessionId: String?
    public let streamURL: String?
    public let subtitleTracks: [SubtitleTrack]
    public let audioTracks: [AudioTrack]

    public init(
        itemId: String,
        playSessionId: String? = nil,
        streamURL: String? = nil,
        subtitleTracks: [SubtitleTrack] = [],
        audioTracks: [AudioTrack] = []
    ) {
        self.itemId = itemId
        self.playSessionId = playSessionId
        self.streamURL = streamURL
        self.subtitleTracks = subtitleTracks
        self.audioTracks = audioTracks
    }
}
