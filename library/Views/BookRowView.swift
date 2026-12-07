//
//  BookRowView.swift
//  library
//
//  Created by Will Peterson on 12/1/26.
//

import SwiftUI

struct BookRowView: View {
    let book: Book
    var body: some View {
        HStack(spacing: 10) {
            BookCover(coverID: book.coverID)
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .frame(width: 65, height: 95)
            
            
            VStack(alignment: .leading) {
                Text(book.title)
                    .font(.headline)
                
                Text(book.authorName?.joined(separator: ", ") ?? "Unknown author")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                if let year = book.publishYear {
                    Text(String(year))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
        }
    }
}

//#Preview {
//    BookRowView()
//}
