//
//  Services.swift
//  library
//
//  Created by Will Peterson on 12/1/26.
//

import Foundation

class OpenLibraryService {
    
    static func searchBooks(query: String) async throws -> [Book] {
        
        var components = URLComponents(string: "https://openlibrary.org/search.json")!
        
        components.queryItems = [
            URLQueryItem(name: "title", value: query),
            URLQueryItem(name: "fields", value: "key,title,author_name,cover_i,first_publish_year,number_of_pages_median"),
            URLQueryItem(name: "limit", value: "15")
        ]
        
        guard let url = components.url else {
            fatalError("Invalid URL")
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(BookSearchResponse.self, from: data)
            return response.books
            
        } catch {
            print(error.localizedDescription)
            throw error
        }
        
    }
}
