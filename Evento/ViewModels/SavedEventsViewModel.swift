//
//  SavedEventsViewModel.swift
//  Evento
//
//  Created by Justin Barry on 12/2/25.
//

import Foundation
import FirebaseFirestore

@MainActor
final class SavedEventsViewModel: ObservableObject {
    
    @Published private(set) var savedEventIDs: Set<String> = []
    @Published private(set) var savedEvents: [StarredEvent] = []
    
//    private var allEvents: [Event] = []   // store the feed events

    private var service: FirestoreSavedEvents?
    private var listener: ListenerRegistration?
    private var currentUserId: String? = nil

    init() {
        NotificationCenter.default.addObserver(
            forName: .userDidLoad,
            object: nil,
            queue: .main
        ) { [weak self] notif in
            guard let uid = notif.object as? String else { return }
            self?.updateUserId(uid)
        }
    }
    
    // MARK: - Update the user
    
    func updateUserId(_ newId: String) {
        guard newId != currentUserId else { return }

        listener?.remove()
        listener = nil
        
        currentUserId = newId
        service = FirestoreSavedEvents(userId: newId)

        listenForSavedEvents()
    }
    
    // MARK: - Listen to starred events
    
    private func listenForSavedEvents() {
        guard let service else { return }

        listener = service.streamSavedEvents { [weak self] events in
            Task { @MainActor in
                self?.savedEvents = events
                
                for event in self!.savedEvents {
                    self?.savedEventIDs.insert(event.id ?? "")
                }
//                self?.refreshSavedEvents()     // 🔥 auto-update list
            }
        }
    }
    


    
    // MARK: - Save
    
    func save(_ event: Event) async {
        guard let service else {
            print("❌ Save failed: no user ID yet")
            return
        }

        do {
            try await service.save(event: event)
        } catch {
            print("❌ Failed to save:", error)
        }
    }
    
    // MARK: - Unsave
    
    func unsave(_ event: Event) async {
        guard let id = event.id else { return }
        guard let service else {
            print("❌ Unsave failed: no user ID yet")
            return
        }

        do {
            try await service.unsave(eventId: id)
        } catch {
            print("❌ Failed to unsave:", error)
        }
    }

    // MARK: - Check status
    
    func isSaved(_ event: Event) -> Bool {
        print(savedEventIDs)
        guard let id = event.id else { return false }
        return savedEventIDs.contains(id)
    }
    
    deinit {
        listener?.remove()
        NotificationCenter.default.removeObserver(self)
    }
}
