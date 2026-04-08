// I define the supported media item kinds.
// I keep `unknown` explicit so new server values do not silently corrupt app behavior.

import Foundation

public enum MediaItemType: Sendable, Hashable {
    case movie
    case series
    case season
    case episode
    case boxSet
    case audio
    case musicAlbum
    case trailer
    case unknown

    /// I map Jellyfin item-kind strings into app-level cases without leaking server strings everywhere.
    public init(apiValue: String) {
        switch apiValue {
        case "Movie": self = .movie
        case "Series": self = .series
        case "Season": self = .season
        case "Episode": self = .episode
        case "BoxSet": self = .boxSet
        case "Audio": self = .audio
        case "MusicAlbum": self = .musicAlbum
        case "Trailer": self = .trailer
        default: self = .unknown
        }
    }
}
