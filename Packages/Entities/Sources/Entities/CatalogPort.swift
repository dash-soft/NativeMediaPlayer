// I define the catalog boundary for browsing and search.
// If I bloat, every adapter pays the price.

import Foundation

public protocol CatalogPort {
    func fetchLibrary() async throws -> [MediaItem]
    func fetchMovie(id: String) async throws -> Movie
    func fetchSeries(id: String) async throws -> Series
    func fetchSeasons(seriesId: String) async throws -> [Season]
    func fetchEpisodes(seasonId: String) async throws -> [Episode]
    func search(query: String) async throws -> [MediaItem]
}
