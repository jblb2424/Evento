//
//  FirestoreEventService.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import Foundation
import FirebaseFirestore

class FirestoreEventService: EventServiceProtocol {
    private let db = Firestore.firestore()
    
    func fetchEvents() async throws -> [Event] {
        print("Fetching events…")

        do {
            let snapshot = try await db.collection("evento").getDocuments()
            
            print("Fetched \(snapshot.documents.count) documents")
            return try snapshot.documents.compactMap { doc in
                do {
                    var event = try doc.data(as: Event.self)
                    event.id = doc.documentID
                    return event                } catch {
                    print("Decoding error for doc \(doc.documentID):", error)
                    return nil
                }
            }
        } catch {
            print("🔥 Firestore fetch error:", error)
            throw error
        }
    }
}
