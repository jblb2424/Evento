//
//  ContentView.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI


struct ContentView: View {
    
    var body: some View {
        TabView {
            FeedView()
                .background(.clear)
                .tabItem {
                    Label("Feed", systemImage: "sparkles")
                }
            
            StarredEventsView()
                .tabItem {
                    Label("Saved", systemImage: "calendar")
                }
            
            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle")
                }
        }
        .background(.clear)
        .accentColor(.primaryColor)

    }
}

#Preview {
    ContentView()
}
