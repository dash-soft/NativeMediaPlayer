// I define DTOs for Jellyfin playback metadata.
// I exist to absorb API weirdness so the domain layer stays clean.

import Foundation
import Entities

public struct MediaStreamDTO: Codable, Sendable {
    // I can represent audio, video, or subtitles.
    // I keep the raw type string here and normalize it later where the app shape is decided.
    public let index: Int
    public let type: String
    public let language: String?
    public let displayTitle: String?
    public let codec: String?
    public let isDefault: Bool
    public let channels: Int?

    // I keep the wire keys explicit so I stay honest about where these names come from.
    enum CodingKeys: String, CodingKey {
        case index = "Index"
        case type = "Type"
        case language = "Language"
        case displayTitle = "DisplayTitle"
        case codec = "Codec"
        case isDefault = "IsDefault"
        case channels = "Channels"
    }
}

public struct MediaSourceDTO: Codable, Sendable {
    // I can carry multiple sources. Right now I let the app pick the first one
    // because that is the simplest workable rule until source selection is a real feature.
    public let id: String?
    public let path: String?
    public let container: String?
    public let mediaStreams: [MediaStreamDTO]?
    public let name: String?
    public let supportsDirectPlay: Bool?
    public let supportsDirectStream: Bool?
    public let supportsTranscoding: Bool?
    public let transcodingUrl: String?

    enum CodingKeys: String, CodingKey {
        case id = "Id"
        case path = "Path"
        case container = "Container"
        case mediaStreams = "MediaStreams"
        case name = "Name"
        case supportsDirectPlay = "SupportsDirectPlay"
        case supportsDirectStream = "SupportsDirectStream"
        case supportsTranscoding = "SupportsTranscoding"
        case transcodingUrl = "TranscodingUrl"
    }
}

public struct PlaybackInfoDTO: Codable, Sendable {
    public let mediaSources: [MediaSourceDTO]
    public let playSessionId: String?

    enum CodingKeys: String, CodingKey {
        case mediaSources = "MediaSources"
        case playSessionId = "PlaySessionId"
    }
}

// MARK: - Mappers to Entities

extension PlaybackInfoDTO {
    public func toPlaybackSession(itemId: String) -> PlaybackSession {
        // I let the first source win for now.
        // If that stops being true, I want the selection strategy changed here instead of leaking into playback UI.
        let source = mediaSources.first
        let streams = source?.mediaStreams ?? []

        // I split tracks once here instead of making every consumer re-filter the same array forever.
        let subtitles = streams
            .filter { $0.type == "Subtitle" }
            .map {
                SubtitleTrack(
                    index: $0.index,
                    language: $0.language,
                    displayTitle: $0.displayTitle,
                    codec: $0.codec,
                    isDefault: $0.isDefault
                )
            }

        let audio = streams
            .filter { $0.type == "Audio" }
            .map {
                AudioTrack(
                    index: $0.index,
                    language: $0.language,
                    displayTitle: $0.displayTitle,
                    codec: $0.codec,
                    channels: $0.channels,
                    isDefault: $0.isDefault
                )
            }

        return PlaybackSession(
            itemId: itemId,
            playSessionId: playSessionId,
            // I prefer a transcoding URL when present because it is usually what the server expects the client to use.
            // I fall back to the raw path to keep direct-play cases alive without a second code path.
            streamURL: source?.transcodingUrl ?? source?.path,
            subtitleTracks: subtitles,
            audioTracks: audio
        )
    }
}
