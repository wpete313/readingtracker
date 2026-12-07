//
//  ContentView.swift
//  library
//
//  Created by Will Peterson on 11/22/26.
//

import SwiftUI

struct ContentView: View {
    @State private var library: [Book] = []
    
    var body: some View {
        
//       
        TabView {
            Tab("Library", systemImage: "books.vertical") {
                LibraryView(library: $library)
            }
            
            Tab("Search", systemImage: "magnifyingglass") {
                DiscoverView(library: $library)
            }
            
            
            Tab("Statistics", systemImage: "chart.bar") {
                StatisticsView()
            }
        }
    }
}

#Preview {
    ContentView()
}
