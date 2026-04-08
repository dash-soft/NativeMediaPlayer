// I define DTOs for Jellyfin user and auth payloads.
// I keep the API naming mess contained at the boundary where it belongs.

import Foundation
import Entities

public struct UserDTO: Codable, Sendable {
    public let id: String
    public let name: String?
    public let serverId: String?
    public let hasPassword: Bool

    enum CodingKeys: String, CodingKey {
        case id = "Id"
        case name = "Name"
        case serverId = "ServerId"
        case hasPassword = "HasPassword"
    }
}

public struct AuthenticationResultDTO: Codable, Sendable {
    public let user: UserDTO?
    public let accessToken: String?
    public let serverId: String?

    enum CodingKeys: String, CodingKey {
        case user = "User"
        case accessToken = "AccessToken"
        case serverId = "ServerId"
    }
}

// MARK: - Mappers to Entities

extension UserDTO {
    public func toUser(serverURL: String) -> User {
        User(
            id: id,
            name: name ?? "",
            serverURL: serverURL
        )
    }
}
