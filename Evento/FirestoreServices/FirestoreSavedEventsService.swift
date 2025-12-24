//
//  FirestoreSavedEventsService.swift
//  Evento
//
//  Created by Justin Barry on 12/2/25.
//

import Foundation
import FirebaseFirestore

/// A dedicated service for saving and unsaving events in Firestore
final class FirestoreSavedEvents {
    
    private let db = Firestore.firestore()
    private let userId: String
    
    init(userId: String) {
        self.userId = userId
    }
    
    private var collectionRef: CollectionReference {
        db.collection("users")
            .document(userId)
            .collection("starredEvents")
    }
    
    
    // MARK: - Save Event
    
    func save(event: Event) async throws {
        guard let eventId = event.id else { return }
        
        try await collectionRef
            .document(eventId)
            .setData([
                "eventId": eventId,
                "starredAt": Timestamp(date: Date()),
                "eventType": event.type ?? "",
                "venueName": event.venueName ?? "",
                "name": event.name ?? "",
                "startDate": event.startDate ?? ""
            ], merge: true)
    }
    
    
    // MARK: - Remove Event
    
    func unsave(eventId: String) async throws {
        try await collectionRef
            .document(eventId)
            .delete()
    }
    
    
    // MARK: - Listen to starred events
    
    func streamSavedEvents(handler: @escaping ([StarredEvent]) -> Void) -> ListenerRegistration {
        return collectionRef
            .order(by: "starredAt", descending: true)
            .addSnapshotListener { snapshot, error in
                
                if let error = error {
                    print("❌ Error streaming saved events:", error)
                    handler([])
                    return
                }
                
                let events: [StarredEvent] = snapshot?.documents.compactMap { doc in
                    try? doc.data(as: StarredEvent.self)
                } ?? []
                
                handler(events)
            }
    }

}
