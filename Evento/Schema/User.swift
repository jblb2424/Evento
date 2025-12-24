//
//  User.swift
//  Evento
//
//  Created by Justin Barry on 12/2/25.
//

import Foundation
struct User: Codable, Identifiable {
    let id: String
    let createdAt: Date
    let savedEvents: [String]?
}
