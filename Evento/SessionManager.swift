//
//  SessionManager.swift
//  Evento
//
//  Created by Justin Barry on 12/2/25.
//

import Foundation
import FirebaseAuth

@Observable
class SessionManager {
    
    var currentUser: User? = nil
    var isLoadingUser = true

    init() {
        Task {
            await loadUser()
        }
    }

    
    @MainActor
    func loadUser() async {
        isLoadingUser = true
        defer { isLoadingUser = false }

        do {
            let user = try await FirestoreUserService.shared.getOrCreateUser()
            self.currentUser = user

            // 🔥 Notify whoever needs the UID (e.g., SavedEventsViewModel)
            NotificationCenter.default.post(
                name: .userDidLoad,
                object: user.id
            )

        } catch {
            print("❌ Failed to load user:", error)
        }
    }
}

