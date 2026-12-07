//
//  SearchRowResult.swift
//  library
//
//  Created by Will Peterson on 12/1/26.
//

import SwiftUI

struct SearchRowResult: View {
    @Binding var result: Book
    @Binding var library: [Book]
    
    var body: some View {
        HStack(spacing: 10) {
            BookCover(coverID: result.coverID)
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .frame(width: 65, height: 95)
            
            
            VStack(alignment: .leading) {
                Text(result.title)
                    .font(.headline)
                
                Text(result.authorName?.joined(separator: ", ") ?? "Unknown author")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                if let year = result.publishYear {
                    Text(String(year))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            Button {
                if !containsBook() {
                    library.append(result)
                }
             //   print(library)
            } label: {
                Image(systemName: containsBook() ? "checkmark.circle.fill" : "plus.circle.fill")
                    .foregroundStyle(containsBook() ? .green : .blue)
                    .font(.title2)
            }
        }
    }
    
    private func containsBook() -> Bool {
        return library.contains(where: { $0.id == result.id})
    }
}

//#Preview {
//    SearchRowResult()
//}
