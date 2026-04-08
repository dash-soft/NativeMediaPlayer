// I define the errors surfaced by the keychain wrapper.
// I stay narrow so callers can react without decoding Security.framework tea leaves.

import Foundation

public enum KeychainError: Error, Equatable {
    case douplicateItem
    case itemNotFound
    case unexpectedData
    case unhandledError(OSStatus)
}
