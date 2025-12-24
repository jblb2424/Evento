//
//  FeedView.swift
//  Evento
//
//  Created by Justin Barry on 12/1/25.
//

import SwiftUI
import Foundation

struct FeedView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Feed")
                    .font(.largeTitle)
                    .padding(.top)
                
                Text("Recommended events will appear here.")
                    .foregroundColor(.gray)
            }
            .navigationTitle("Feed")
        }
        .background(.clear)
    }
}
