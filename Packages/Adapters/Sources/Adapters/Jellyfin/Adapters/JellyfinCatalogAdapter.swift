// I am the Jellyfin catalog adapter stub.
// The protocol shape matters now; the HTTP details can catch up when they are real.

import Foundation
import Entities

public struct JellyfinCatalogAdapter: CatalogPort, Sendable {
    private let client: JellyfinClient

    public init(client: JellyfinClient) {
        self.client = client
    }

    public func fetchLibrary() async throws -> [MediaItem] {
        throw AdapterError.notImplemented
    }

    public func fetchMovie(id: String) async throws -> Movie {
        throw AdapterError.notImplemented
    }

    public func fetchSeries(id: String) async throws -> Series {
        throw AdapterError.notImplemented
    }

    public func fetchSeasons(seriesId: String) async throws -> [Season] {
        throw AdapterError.notImplemented
    }

    public func fetchEpisodes(seasonId: String) async throws -> [Episode] {
        throw AdapterError.notImplemented
    }

    public func search(query: String) async throws -> [MediaItem] {
        throw AdapterError.notImplemented
    }
}
