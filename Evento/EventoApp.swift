//
//  EventoApp.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
//    FirebaseApp.configure()

    return true
  }
}

@main
struct EventoApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @State private var session: SessionManager
    @State private var savedEventsVM: SavedEventsViewModel
    @State private var eventsVM: EventsViewModel
    
    init() {
        FirebaseApp.configure()
        let navBarAppearance = UINavigationBarAppearance()
        
        //Nav Bar appearance
        let navAppearance = UINavigationBar.appearance()
        navAppearance.titleTextAttributes = [.foregroundColor: UIColor(named: "PrimaryColor")!]
        navAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor(named: "PrimaryColor")!]
        
        // Tab Bar Appearance
//        let tabBarAppearance = UITabBarAppearance()
//        tabBarAppearance.configureWithOpaqueBackground()
//        tabBarAppearance.backgroundColor = .appBackground  // Your tab bar color
//        
//        UITabBar.appearance().standardAppearance = tabBarAppearance
//        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
        
        
        _session = State(initialValue: SessionManager())
        _eventsVM = State(initialValue: EventsViewModel())
        _savedEventsVM = State(initialValue: SavedEventsViewModel())
    }
    
    var body: some Scene {
        WindowGroup {
            ZStack() {
                Color.blue
                    .ignoresSafeArea()
                ContentView()
                    .environment(session)
                    .environmentObject(savedEventsVM)
                    .environmentObject(eventsVM)
                    .background(.clear)        // 👈 Your color
            }
        }
    }
}
