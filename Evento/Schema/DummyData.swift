//
//  DummyData.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import Foundation

let dummyEvent1 = Event(
    id: "1",
    context: "https://schema.org",
    type: "MusicEvent",
    eventAttendanceMode: "https://schema.org/OfflineEventAttendanceMode",
    eventStatus: "https://schema.org/EventScheduled",
    image: "https://example.com/image1.jpg",
    url: "https://example.com/event1",
    name: "Foxy Shazam Live",
    startDate: "2025-12-01T18:30:00-05:00",
    venueName: "Gramercy Theatre",
    venueSlug: "gramercy-theatre",

    // Flattened Location Fields
    locationName: "Gramercy Theatre",
    locationType: "Place",
    locationSameAs: "https://www.livenation.com/venue/KovZpZAEAdaA/gramercy-theatre",

    locationAddressType: "PostalAddress",
    locationAddressLocality: "New York",
    locationAddressRegion: "NY",
    locationAddressPostalCode: "10010",
    locationAddressStreetAddress: "127 East 23rd Street",

    locationAddressCountryType: "Country",
    locationAddressCountryName: "US",

    locationGeoType: "GeoCoordinates",
    locationGeoLatitude: 40.73975368,
    locationGeoLongitude: -73.98501292
)

let dummyEvent2 = Event(
    id: "2",
    context: "https://schema.org",
    type: "MusicEvent",
    eventAttendanceMode: "https://schema.org/OfflineEventAttendanceMode",
    eventStatus: "https://schema.org/EventScheduled",
    image: "https://example.com/image2.jpg",
    url: "https://example.com/event2",
    name: "Indie Night — Lower East Side",
    startDate: "2025-12-05T20:00:00-05:00",
    venueName: "Bowery Ballroom",
    venueSlug: "bowery-ballroom",

    // Flattened Location Fields
    locationName: "Bowery Ballroom",
    locationType: "Place",
    locationSameAs: "https://www.boweryballroom.com",

    locationAddressType: "PostalAddress",
    locationAddressLocality: "New York",
    locationAddressRegion: "NY",
    locationAddressPostalCode: "10002",
    locationAddressStreetAddress: "6 Delancey Street",

    locationAddressCountryType: "Country",
    locationAddressCountryName: "US",

    locationGeoType: "GeoCoordinates",
    locationGeoLatitude: 40.7203383,
    locationGeoLongitude: -73.9930167
)


let sampleEvents: [Event] = [
    dummyEvent1,
    dummyEvent2
]


