//
//  SearchView.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI

struct SearchView: View {
    @State private var mapViewModel = MapViewModel()
    @EnvironmentObject var savedVM: EventsViewModel

    var body: some View {
        NavigationStack {
            NYCMapView(viewModel: mapViewModel)
                .navigationTitle("Search")
                .onAppear {
                    Task {
                        try? await Task.sleep(nanoseconds: 300_000_000) // allow async load
                        mapViewModel.loadAnnotations(from: savedVM.events)
                        mapViewModel.updateCameraForUserLocation()
                    }
                }
        }
    }
}




#Preview {
    SearchView()
}
