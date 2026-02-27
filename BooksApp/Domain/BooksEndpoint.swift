//
//  DataEndpoint.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import Foundation

enum BooksEndpoint: APIEndpoint {

    case getBooks(page: Int?)
    case getBook(Int)
    
    var scheme: String { "https" }

    var host: String { "gutendex.com" }

    var method: HTTPMethod { .get }

    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .getBooks(let page):
            guard let page = page else { return nil }
            return [URLQueryItem(name: "page", value: "\(page)")]
        case .getBook:
            return nil
        }
    }

    var path: String {

        switch self {

        case .getBook(let id):
            return "/books/\(id)"
        case .getBooks:
            return "/books"
        }
    }
}
