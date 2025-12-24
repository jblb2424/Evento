//
//  StarredEventsView.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI

struct StarredEventsView: View {
    @EnvironmentObject var savedVM: SavedEventsViewModel
    
    
    //Convert savedEvents to Event for the card
    var events: [Event] {
        var retEvents: [Event] = []
        for saved in savedVM.savedEvents {
            retEvents.append(Event.fromStarred(saved))
        }
        
        return retEvents
    }

    var body: some View {
        NavigationStack {
            VStack {
                if savedVM.savedEvents.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "star")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary)

                        Text("No Starred Events Yet")
                            .font(.title3)
                            .bold()

                        Text("Events you save will appear here.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 80)

                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(self.events) { event in
                                EventCard(event: event)
                                    .environmentObject(savedVM)   // pass down VM
                                    .padding(.horizontal)
                                Divider()
                            }
                        }
                        .padding(.top, 12)
                    }
                    .background(.appBackground)
                }
            }
            .navigationTitle("Saved")
        }
    }
}

#Preview {
    StarredEventsView()
        .environmentObject(SavedEventsViewModel())  // dummy VM for preview
}
