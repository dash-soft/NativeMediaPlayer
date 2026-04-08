// I am a thin wrapper around Security.framework keychain calls.
// The framework API is old and grumpy, so I keep the ugliness quarantined.

import Foundation
import Security

// I am final because I do not want people subclassing me
// and turning a simple wrapper into a horror show.
public final class KeychainManager: Sendable {
    // I expose a shared instance because I am stateless apart from the service namespace.
    // I do not need a factory pattern and a committee meeting for a thin keychain helper.
    public static let shared = KeychainManager()
    
    // I use the service name to scope entries inside the keychain.
    // If you change it carelessly, your "missing credentials" bug will be self-inflicted.
    private let service: String
    
    public init(service: String = "App.MediaServers") {
        self.service = service
    }
    
    public func savePassword(_ password: String, account: String) throws {
        // I feed Security.framework bytes, not your nice Swift string.
        // I convert once up front and keep the rest of the function about keychain semantics.
        let data = Data(password.utf8)
        
        // I describe the item to add with this query.
        // Class + service + account is the identity; value data is the payload.
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]
        
        // I try the simple path first.
        // If the item already exists, Security.framework complains instead of replacing it.
        let status = SecItemAdd(query as CFDictionary, nil)
        
        if status == errSecDuplicateItem {
            // I treat duplicate writes as normal. Blowing up here would be amateur hour.
            // I rebuild the query without the value because updates split identity from changed fields.
            let updateQuery: [String: Any] = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: service,
                kSecAttrAccount as String: account,
            ]
            
            // I only change the password bytes here.
            // I keep the update payload minimal so the intent stays obvious.
            let attributesToUpdate: [String: Any] = [
                kSecValueData as String: data
            ]
            
            // I do a second call because Security.framework has no "upsert" and convenience was apparently too modern.
            let updateStatus = SecItemUpdate(updateQuery as CFDictionary, attributesToUpdate as CFDictionary)
            
            guard updateStatus == errSecSuccess else {
                throw KeychainError.unhandledError(updateStatus)
            }
            return
        }
        
        // I treat anything other than success or duplicate as a real framework rejection.
        guard status == errSecSuccess else {
            throw KeychainError.unhandledError(status)
        }
    }
    
    public func readPassword(account: String) throws -> String {
        // I ask for exactly one matching item and request the raw bytes back.
        // If I leave this vague, I will decode the wrong thing and blame Swift for my own mess.
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        // I read from an untyped out-parameter because of course that is what this API does.
        var result: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        // I treat missing credentials as a normal state, not an exceptional mystery novel.
        guard status != errSecItemNotFound else {
            throw KeychainError.itemNotFound
        }
        
        // I treat anything else as a framework or entitlement problem and surface it clearly.
        guard status == errSecSuccess else {
            throw KeychainError.unhandledError(status)
        }
        
        // I get untyped soup back from Security.framework, so I validate it or enjoy garbage.
        guard let data = result as? Data, let password = String(data: data, encoding: .utf8) else {
            throw KeychainError.unexpectedData
        }
        
        return password
    }
    
    public func deletePassword(account: String) throws {
        // I use the same identity fields for delete as I use for create and read.
        // Consistency matters more than being clever here.
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        
        // I treat deleting a missing item as fine. Idempotence beats drama.
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.unhandledError(status)
        }
    }
}
