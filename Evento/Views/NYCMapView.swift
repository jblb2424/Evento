//
//  Map.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
import Foundation
import SwiftUI
import MapKit

struct NYCMapView: View {
    @Bindable var viewModel: MapViewModel
    
    var body: some View {
        ZStack {
            Map(position: $viewModel.cameraPosition) {
                
                // IMPORTANT: The content must return MapContent
                ForEach(viewModel.annotations) { annotation in
                    Annotation(annotation.title, coordinate: annotation.coordinate) {
                        Button {
                            viewModel.selectedEvent = annotation.event
                            
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                viewModel.showEventCard = true
                            }
                        } label: {
                            //TODO: Change to ID
                            let isSelected = viewModel.selectedEvent?.id == annotation.event.id
                            Image(systemName: annotation.event.mapSymbolName)
                                .font(.system(size: 32))                 // baseline size
                                .scaleEffect(0.50)                       // ← % size (45%)
                                .foregroundColor(.white)
                                .padding(6)
                                .background(
                                    Circle()
                                        .fill(Color("PrimaryColor"))
                                        .scaleEffect(0.75)
                                )
                                .scaleEffect(isSelected ? 1.00 : 0.75)    // ← animate scale
                                .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isSelected)
                        }
                    }
                }
            }
            .mapControls {
                MapCompass()
                MapPitchToggle()
                MapUserLocationButton()
                MapScaleView()
            }
            
            if viewModel.showEventCard, let event = viewModel.selectedEvent {
                EventBottomCard(event: event, dismiss: {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                        viewModel.showEventCard = false
                        viewModel.selectedEvent = nil
                    }
                })
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .padding(.bottom, 12)
            }
        }
    }
}

extension Event {
    var mapSymbolName: String {
        let type = (self.type ?? "").lowercased()
        
        switch true {
        case type.contains("music"):
            return "music.note"
            
        case type.contains("food"):
            return "fork.knife"

        case type.contains("comedy"):
            return "theatermasks.fill"
            
        case type.contains("meetup"):
            return "person.2.circle.fill"
            
        case type.contains("sports"):
            return "sportscourt.fill"

        case type.contains("theatre"), type.contains("theater"):
            return "ticket.fill"
            
        default:
            return "mappin"  // fallback pin
        }
    }
}
