//
//  EventsViewModel.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import Foundation
import SwiftUI

@Observable
class EventsViewModel: ObservableObject {
    private let service = EventServiceFactory.makeService()
//    private let savedVM: SavedEventsViewModel   // ← injected
    
    var events: [Event] = []
    var isLoading = false
    var errorMessage: String?
        
    init() {
        loadEvents()
    }
    
    private func loadEvents() {
        Task {
            do {
                isLoading = true
                let loaded = try await service.fetchEvents()
                
                events = loaded
                isLoading = false
                
                // 🔥 sync starred events
//               await savedVM.updateEventsFromFeed(loaded)

            } catch {
                isLoading = false
                errorMessage = error.localizedDescription
            }
        }
    }
}


protocol EventServiceProtocol {
    func fetchEvents() async throws -> [Event]
}

class EventServiceFactory {
    static func makeService() -> EventServiceProtocol {
        if AppConfig.useMockData {
            return MockEventService()
        } else {
            return FirestoreEventService()
        }
    }
}

class MockEventService: EventServiceProtocol {
    
    func fetchEvents() async throws -> [Event] {
        // You already have these defined earlier

        
        return sampleEvents
    }
}
