//
//  Schema.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import Foundation
import FirebaseFirestore

struct Event: Codable, Identifiable {
    @DocumentID var id: String?
    var context: String?
    var type: String?
    var eventAttendanceMode: String?
    var eventStatus: String?
    var image: String?
    var url: String?
    var name: String?
    var startDate: String?
    var venueName: String?
    var venueSlug: String?

    // Flattened location fields
    var locationName: String?
    var locationType: String?
    var locationSameAs: String?
    var locationAddressType: String?
    var locationAddressLocality: String?
    var locationAddressRegion: String?
    var locationAddressPostalCode: String?
    var locationAddressStreetAddress: String?
    var locationAddressCountryType: String?
    var locationAddressCountryName: String?
    var locationGeoType: String?
    var locationGeoLatitude: Double?
    var locationGeoLongitude: Double?

    enum CodingKeys: String, CodingKey {
        case context = "@context"
        case type = "@type"
        case eventAttendanceMode
        case eventStatus
        case image
        case url
        case name
        case startDate
        case venueName = "venue_name"
        case venueSlug = "venue_slug"

        // Flattened location keys
        case locationName = "location.name"
        case locationType = "location.@type"
        case locationSameAs = "location.sameAs"

        case locationAddressType = "location.address.@type"
        case locationAddressLocality = "location.address.addressLocality"
        case locationAddressRegion = "location.address.addressRegion"
        case locationAddressPostalCode = "location.address.postalCode"
        case locationAddressStreetAddress = "location.address.streetAddress"
        case locationAddressCountryType = "location.address.addressCountry.@type"
        case locationAddressCountryName = "location.address.addressCountry.name"

        case locationGeoType = "location.geo.@type"
        case locationGeoLatitude = "location.geo.latitude"
        case locationGeoLongitude = "location.geo.longitude"
    }
    
    static func fromStarred(_ s: StarredEvent) -> Event {
        Event(
            id: s.eventId,
            type: s.eventType,
            name: s.name,
            startDate: s.startDate,
            venueName: s.venueName
        )
    }
    
}




