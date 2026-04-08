// I define the auth boundary for external providers.
// I keep the contract small so adapters can implement me without dragging in the world.

import Foundation

public protocol AuthPort {
    func login(serverURL: String, username: String, password: String) async throws -> User
    func logout() async throws
}
