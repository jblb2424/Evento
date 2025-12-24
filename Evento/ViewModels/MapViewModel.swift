//
//  MapViewModel.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import Foundation
import MapKit
import CoreLocation
import SwiftUI

struct EventAnnotation: Identifiable {
    let id = UUID()
    let title: String
    let coordinate: CLLocationCoordinate2D
    let event: Event
}

import SwiftUI
import MapKit
import CoreLocation

@Observable
class MapViewModel: NSObject, CLLocationManagerDelegate {
    
    // MARK: - Map State
    var cameraPosition: MapCameraPosition
    var annotations: [EventAnnotation] = []
    
    // MARK: - UI State
    var selectedEvent: Event? = nil
    var showEventCard: Bool = false
        
    // Location Manager
    private let locationManager = CLLocationManager()
    
    // NYC Geographic Bounds
    private let nycMinLat = 40.4774
    private let nycMaxLat = 40.9176
    private let nycMinLon = -74.2591
    private let nycMaxLon = -73.7004
    
    
    // MARK: - Init
    override init() {
        self.cameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 40.7128, longitude: -74.0060),
                span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
            )
        )
        
        super.init()
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
    }
    
    
    // MARK: - Load Annotations
    func loadAnnotations(from events: [Event]) {
        annotations = events.compactMap { event in
            guard let lat = event.locationGeoLatitude,
                  let lon = event.locationGeoLongitude else {
                return nil
            }
            
            return EventAnnotation(
                title: event.name ?? event.locationName ?? "Unnamed Event",
                coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                event: event
            )
        }
    }
    
    
    // MARK: - Location Handling
    func updateCameraForUserLocation() {
        locationManager.requestLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let userLocation = locations.first else { return }
        
        let lat = userLocation.coordinate.latitude
        let lon = userLocation.coordinate.longitude
        
        if isInsideNYC(lat: lat, lon: lon) {
            cameraPosition = .region(
                MKCoordinateRegion(
                    center: userLocation.coordinate,
                    span: .init(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
            )
        } else {
            recenterToNYC()
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error:", error)
        recenterToNYC()
    }
    
    
    // MARK: - Helpers
    private func isInsideNYC(lat: Double, lon: Double) -> Bool {
        return lat >= nycMinLat &&
               lat <= nycMaxLat &&
               lon >= nycMinLon &&
               lon <= nycMaxLon
    }
    
    func recenterToNYC() {
        cameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 40.7128, longitude: -74.0060),
                span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
            )
        )
    }
}

