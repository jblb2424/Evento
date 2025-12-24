//
//  SavedEvent.swift
//  Evento
//
//  Created by Justin Barry on 12/3/25.
//

import Foundation
import FirebaseFirestore
struct StarredEvent: Identifiable, Codable {
    @DocumentID var id: String?        // Firestore document ID
    
    let eventId: String                // Same as id, but stored explicitly
    let starredAt: Date                // Firestore Timestamp → Date
    let eventType: String
    let venueName: String
    let name: String
    let startDate: String
    
    init(
        id: String? = nil,
        eventId: String,
        starredAt: Date = Date(),
        eventType: String = "",
        venueName: String = "",
        name: String = "",
        startDate: String = ""
    ) {
        self.id = id
        self.eventId = eventId
        self.starredAt = starredAt
        self.eventType = eventType
        self.venueName = venueName
        self.name = name
        self.startDate = startDate
    }
}
