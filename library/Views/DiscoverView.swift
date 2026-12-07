//
//  DiscoverView.swift
//  library
//
//  Created by Will Peterson on 11/22/26.
//

import SwiftUI

struct DiscoverView: View {
    @State private var searchText = ""
    @State private var searchResults: [Book] = []
    @State private var errorMessage: String?
    @State private var isLoading = false
    
    @Binding var library: [Book]
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Search Books")
                .font(.title)
                .fontWeight(.bold)
            
            HStack {
                
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                
                TextField("Search by title", text: $searchText)
                    .submitLabel(.search)
                    .onSubmit {
                        Task {
                            await searchBooks()
                        }
                    }
                
                if !searchText.isEmpty {
                    Button {
                        searchText = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(10)
            .background(Color(.systemGray5))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            if isLoading {
                Text("Loading...")
                    .foregroundStyle(.secondary)
            }
            
            if errorMessage != nil {
                Text(errorMessage ?? "")
            }
            
            ScrollView {
                ForEach($searchResults) { $result in
                    SearchRowResult(result: $result, library: $library)
                }
            }
            
            Spacer()
        }
        .padding()
    }
    
    private func searchBooks() async {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        errorMessage = nil
        isLoading = true
        
        do {
            searchResults = try await OpenLibraryService.searchBooks(query: searchText)
        } catch {
            errorMessage = "Unable to load books."
        }
        
        if (searchResults.isEmpty) {
            errorMessage = "No results found."
        }
        isLoading = false
    }
}

#Preview {
    @Previewable @State var library: [Book] = []
    DiscoverView(library: $library)
}
