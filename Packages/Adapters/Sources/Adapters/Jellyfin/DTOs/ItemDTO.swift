// I define DTOs for Jellyfin item payloads.
// The API speaks PascalCase; Swift does not, and I keep that mismatch out of the rest of the app.

import Foundation
import Entities

public struct StudioDTO: Codable, Sendable {
    public let name: String?
    public let id: String

    // I keep CodingKeys explicit so the wire format stays quarantined at the boundary.
    enum CodingKeys: String, CodingKey {
        case name = "Name"
        case id = "Id"
    }
}

public struct ItemDTO: Codable, Sendable {
    // I stay intentionally broad because Jellyfin sends one huge item shape for many media kinds.
    // The app can narrow me later; I do not pretend the API is cleaner than it is.
    public let id: String
    public let name: String?
    public let overview: String?
    public let productionYear: Int?
    public let imageTags: [String: String]?
    public let type: String
    public let runTimeTicks: Int64?
    public let genres: [String]?
    public let studios: [StudioDTO]?
    public let communityRating: Float?
    public let officialRating: String?
    public let status: String?
    public let childCount: Int?
    public let parentId: String?
    public let seriesId: String?
    public let seasonId: String?
    public let indexNumber: Int?
    public let parentIndexNumber: Int?

    // I keep coding keys explicit so schema drift is visible instead of magical.
    enum CodingKeys: String, CodingKey {
        case id = "Id"
        case name = "Name"
        case overview = "Overview"
        case productionYear = "ProductionYear"
        case imageTags = "ImageTags"
        case type = "Type"
        case runTimeTicks = "RunTimeTicks"
        case genres = "Genres"
        case studios = "Studios"
        case communityRating = "CommunityRating"
        case officialRating = "OfficialRating"
        case status = "Status"
        case childCount = "ChildCount"
        case parentId = "ParentId"
        case seriesId = "SeriesId"
        case seasonId = "SeasonId"
        case indexNumber = "IndexNumber"
        case parentIndexNumber = "ParentIndexNumber"
    }
}

// MARK: - Mappers to Entities

extension ItemDTO {
    public func toMediaItem() -> MediaItem {
        // I use default empty values here so the rest of the app does not trip over half-baked payloads.
        MediaItem(
            id: id,
            title: name ?? "",
            overview: overview,
            year: productionYear,
            imageTags: imageTags ?? [:],
            type: MediaItemType(apiValue: type)
        )
    }

    public func toMovie() -> Movie {
        // I turn missing arrays into empty arrays because optional genres and studios are just busywork downstream.
        Movie(
            base: toMediaItem(),
            runtimeTicks: runTimeTicks,
            genres: genres ?? [],
            studios: studios?.compactMap(\.name) ?? [],
            communityRating: communityRating,
            officialRating: officialRating
        )
    }

    public func toSeries() -> Series {
        // I collapse unknown status values to nil instead of exploding the model over one unexpected string.
        Series(
            base: toMediaItem(),
            status: status.flatMap { SeriesStatus(rawValue: $0) },
            seasonCount: childCount
        )
    }

    public func toSeason() -> Season {
        // I use these numeric fallbacks defensively.
        // The server should send them, but I do not let sloppy data make the app faceplant.
        Season(
            id: id,
            seriesId: seriesId ?? "",
            name: name ?? "",
            seasonNumber: indexNumber ?? 0,
            episodeCount: childCount,
            imageTags: imageTags ?? [:]
        )
    }

    public func toEpisode() -> Episode {
        // I assume episode numbering can be incomplete in server payloads.
        // A default of zero is not beautiful, but it is predictable and easy to detect later.
        Episode(
            id: id,
            seriesId: seriesId ?? "",
            seasonId: seasonId,
            name: name ?? "",
            overview: overview,
            seasonNumber: parentIndexNumber ?? 0,
            episodeNumber: indexNumber ?? 0,
            runtimeTicks: runTimeTicks,
            imageTags: imageTags ?? [:]
        )
    }

    public func toMediaCollection() -> MediaCollection {
        // I keep collections lightweight by design; fetch actual members somewhere else.
        MediaCollection(
            id: id,
            name: name ?? "",
            itemsCount: childCount
        )
    }
}
