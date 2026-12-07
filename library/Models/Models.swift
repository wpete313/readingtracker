//
//  Models.swift
//  library
//
//  Created by Will Peterson on 12/1/26.
//

import Foundation

enum ReadingStatus: String {
    case wantToRead = "Want to Read"
    case currentlyReading = "Currently Reading"
    case finished = "Finished"
}

struct BookSearchResponse: Codable {
    let books: [Book]
    
    enum CodingKeys: String, CodingKey {
        case books = "docs"
    }
}

struct Book: Codable, Identifiable {
    let key: String
    var id: String {key}
    
    let title: String
    let authorName: [String]?
    let coverID: Int?
    let publishYear: Int?
    let numPages: Int?
    var status: ReadingStatus = .wantToRead
    
    enum CodingKeys: String, CodingKey {
        case key
        case title
        case authorName = "author_name"
        case coverID = "cover_i"
        case publishYear = "first_publish_year"
        case numPages = "number_of_pages_median"
    }
}

//struct Book: Identifiable {
//    var id: String
//    var title: String
//    var authors: [String]?
//    var coverID: Int?
//    var publishYear: Int?
//    var pageCount: Int?
//    
//    var status: ReadingStatus = .wantToRead
//}
