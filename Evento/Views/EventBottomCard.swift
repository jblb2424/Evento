//
//  EventBottomCard.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI
import MapKit

struct EventCard: View {
    @EnvironmentObject var savedVM: SavedEventsViewModel
    let event: Event
    
    var eventName: String {
        event.name?.isEmpty == false ? event.name! : "Unknown Event"
    }
    
    var eventType: String {
        let retEvent = event.type?.isEmpty == false ? event.type!.replacingOccurrences(of: "Event", with: "") : "Unknown Type"
        
        return retEvent.isEmpty == false ? retEvent : "No Category"
    }

    var subtitle: String {
        let venue = (event.venueName?.isEmpty == false) ? event.venueName! : "Unknown Venue"
        
        return "\(venue) | \(eventType)"
    }

    var date: String {
        let raw = event.startDate ?? ""

        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        guard let parsed = iso.date(from: raw) ??
                           ISO8601DateFormatter().date(from: raw) else {
            return "Unknown Date"
        }

        let df = DateFormatter()
        df.dateFormat = "MMMM d"
        return df.string(from: parsed)
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(eventName)
                    .font(.system(size: 20, weight: .bold))

                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.primary)

                Text(date)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }

            Spacer()

            
            // ⭐ save button
            SaveButton(event: event)
                .padding(.top, 52)
        }
    }
}


struct EventBottomCard: View {
    let event: Event
    let dismiss: () -> Void
    
    var body: some View {
        VStack {
            Spacer()

            EventCard(event: event)
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .fill(.background)
                        .shadow(color: Color.black.opacity(0.15), radius: 20, y: -6)
                )
        }
        .padding(16)
        .background(
            Color.black.opacity(0.0001)
                .onTapGesture { dismiss() }
        )
    }
}


#Preview {
    EventBottomCard(event: dummyEvent1, dismiss: {})
        .environmentObject(SavedEventsViewModel())
    
}
