//
//  BookCover.swift
//  library
//
//  Created by Will Peterson on 12/1/26.
//

import SwiftUI

struct BookCover: View {
    
    let coverID: Int?
    
    
    var body: some View {

        if let coverID = coverID,
           let url = URL(string: "https://covers.openlibrary.org/b/id/\(coverID)-M.jpg") {

            AsyncImage(url: url) { phase in

                if let image = phase.image {
                    image
                        .resizable()
                        .scaledToFit()

                } else if phase.error != nil {
                    placeholder

                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity,
                               maxHeight: .infinity)
                }
            }

        } else {
            placeholder
        }
    }

    private var placeholder: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(Color.gray.opacity(0.15))
            .overlay {
                Image(systemName: "book.closed")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
            }
        }
    }
