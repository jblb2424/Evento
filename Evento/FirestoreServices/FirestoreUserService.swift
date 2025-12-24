//
//  FirestoreUserService.swift
//  Evento
//
//  Created by Justin Barry on 12/2/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class FirestoreUserService {
    private let db = Firestore.firestore()
    static let shared = FirestoreUserService()
    private let userDefaultsKey = "evento_user_id"

    func getOrCreateUser() async throws -> User {

        // 1️⃣ Check local persistence for user ID
        if let existingUserID = UserDefaults.standard.string(forKey: userDefaultsKey) {
            // Try fetching user
            let doc = try await db.collection("users").document(existingUserID).getDocument()

            if let user = try? doc.data(as: User.self) {
                print("Returning existing Firestore user")
                return user
            }
        }

        // 2️⃣ No stored user OR Firestore doc missing → create one
        print("Creating new anonymous user…")

        // Ensure anonymous Firebase Auth user exists
        let authUser = try await ensureAnonymousAuthUser()

        // Create a matching Firestore user
        let newUser = User(
            id: authUser.uid,
            createdAt: Date(),
            savedEvents: nil
        )

        try db.collection("users").document(authUser.uid).setData(from: newUser)

        // Save ID locally
        UserDefaults.standard.set(authUser.uid, forKey: userDefaultsKey)

        return newUser
    }
    
    func ensureAnonymousAuthUser() async throws -> FirebaseAuth.User {
        if let current = Auth.auth().currentUser {
            return current
        }
        let result = try await Auth.auth().signInAnonymously()
        return result.user
    }

}
