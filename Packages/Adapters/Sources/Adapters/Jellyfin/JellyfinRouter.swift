// I define Jellyfin endpoints.
// I keep routes in one place because scattering strings across the codebase is how bugs breed.

import Foundation

public enum JellyfinRouter {
    // I am the contract for endpoint identity.
    // Once request building exists, it should depend on me instead of ad-hoc strings.
    case getItems(userId: String)
    case getItem(userId: String, itemId: String)
    case getSeasons(seriesId: String)
    case getEpisodes(seriesId: String, seasonId: String)
    case search(userId: String, query: String)
    case authenticateByName
    case logout
    case getPlaybackInfo(itemId: String)
    case reportPlaybackProgress
    case reportPlaybackStopped

    public var path: String {
        switch self {
        case .getItems(let userId):
            // I use the same base endpoint for library and search right now.
            "/Users/\(userId)/Items"
        case .getItem(let userId, let itemId):
            "/Users/\(userId)/Items/\(itemId)"
        case .getSeasons(let seriesId):
            "/Shows/\(seriesId)/Seasons"
        case .getEpisodes(let seriesId, _):
            // I carry seasonId even though the current path does not use it yet.
            // That is my hint that request parameters will likely need it once query construction lands.
            "/Shows/\(seriesId)/Episodes"
        case .search(let userId, _):
            "/Users/\(userId)/Items"
        case .authenticateByName:
            "/Users/AuthenticateByName"
        case .logout:
            "/Sessions/Logout"
        case .getPlaybackInfo(let itemId):
            "/Items/\(itemId)/PlaybackInfo"
        case .reportPlaybackProgress:
            "/Sessions/Playing/Progress"
        case .reportPlaybackStopped:
            "/Sessions/Playing/Stopped"
        }
    }

    public var method: String {
        switch self {
        // I mirror an API that is not perfectly REST-pure, because of course it is not.
        case .getItems, .getItem, .getSeasons, .getEpisodes, .search:
            "GET"
        case .authenticateByName, .getPlaybackInfo, .reportPlaybackProgress,
             .reportPlaybackStopped, .logout:
            "POST"
        }
    }
}
