//
//  SaveButton.swift
//  Evento
//
//  Created by Justin Barry on 12/2/25.
//

import Foundation
import SwiftUI

import SwiftUI

struct SaveButton: View {
    @EnvironmentObject var savedVM: SavedEventsViewModel
    
    let event: Event
    let size: CGFloat = 20        // ← fixed width & height

    var isSaved: Bool {
        savedVM.isSaved(event)
    }

    var body: some View {
        Button {
            Task {
                if isSaved {
                    await savedVM.unsave(event)
                } else {
                    await savedVM.save(event)
                }
            }
        } label: {
            Image(systemName: isSaved ? "star.fill" : "star")
                .resizable()
                .scaledToFit()
                .frame(width: size, height: size)     // ← fixed size here
                .foregroundColor(isSaved ? .starYellow : .primary)
                .animation(.spring(response: 0.25, dampingFraction: 0.8), value: isSaved)
        }
        .buttonStyle(.plain)
    }
}

