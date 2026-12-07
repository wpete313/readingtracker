//
//  LibraryView.swift
//  library
//
//  Created by Will Peterson on 11/22/26.
//

import SwiftUI

struct LibraryView: View {
    @State private var selectedFilter = "Want to Read"
    @Binding var library: [Book]

    private let filters = [
  //      "All",
        "Want to Read",
        "Currently Reading",
        "Finished"
    ]
    
    var filteredBooks: [Book] {
//        if selectedFilter == "All" {
//            return library
//        }

        return library.filter {
            $0.status.rawValue == selectedFilter
        }
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("My Library")
                .font(.title)
                .fontWeight(.bold)
            
            Picker("Filter", selection: $selectedFilter) {
                ForEach(filters, id: \.self) { filter in
                    Text(filter)
                }
            }
            .pickerStyle(.segmented)
            
            ScrollView {
                ForEach(filteredBooks) {book in
                    BookRowView(book: book)
                }
            }
            
            Spacer()
        }
        .padding()
    }
}

//#Preview {
//    LibraryView()
//}
