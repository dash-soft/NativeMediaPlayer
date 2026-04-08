// I define keychain key helpers for media servers.
// I centralize the account key format so it does not fork into nonsense later.

import Foundation
import Entities

public extension MediaServer {
    var keychainAccountKey: String {
        id.uuidString
    }
}
