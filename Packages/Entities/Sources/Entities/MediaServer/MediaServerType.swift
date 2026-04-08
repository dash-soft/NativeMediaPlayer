// I define the supported media server backends.
// I am tiny right now, which is exactly how enums stay maintainable.

import Foundation

public enum MediaServerType: String, Codable, Hashable, CaseIterable {
    case plex
    case jellyfin
    case emby
    
    public var id: String { rawValue }
    
    public var displayName: String {
        switch self {
            case .plex: return "Plex"
            case .emby: return "Emby"
            case .jellyfin: return "Jellyfin"
        }
    }
}
