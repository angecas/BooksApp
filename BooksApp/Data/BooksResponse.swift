//
//  BooksResponse.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import Foundation

struct BooksResponse: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [Book]
}

extension BooksResponse: Equatable {}

struct Book: Codable, Identifiable {
    let id: Int
    let title: String
    let authors: [Author]
    let summaries: [String]
    let editors: [Author]
    let translators: [Author]
    let subjects: [String]
    let bookshelves: [String]
    let languages: [String]
    let copyright: Bool?
    let mediaType: String
    let formats: [String: String]
    let downloadCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case authors
        case summaries
        case editors
        case translators
        case subjects
        case bookshelves
        case languages
        case copyright
        case mediaType = "media_type"
        case formats
        case downloadCount = "download_count"
    }
}

extension Book: Equatable {}

extension Book {

    var summariesString: String {

        let summaries = self.summaries.map { $0 }.joined(separator: "\n")
        return summaries
    }

    var authorsNames: String {

        let authorsNames: String = self.authors.count == 1 ? "Author: " : "Authors: "
        let names = self.authors.map { $0.name }.joined(separator: ", ")
        return authorsNames + names
    }

    var subjectsString: String {

        let names = self.subjects.map { $0 }.joined(separator: ", ")
        return  names
    }

    var bookShelvesString: String {

        let names = self.bookshelves.map { $0 }.joined(separator: ", ")
        return  names
    }
    
    var coverUrl: URL? {
        if let urlLink = self.formats["image/jpeg"] {
            return URL(string: urlLink)
        }
        return nil
    }
    
    var textUrl: URL? {
        if let urlLink = self.formats["text/html"] {
            return URL(string: urlLink)
        }
        return nil
    }
    
    var Url: URL? {
        if let urlLink = self.formats["image/jpeg"] {
            return URL(string: urlLink)
        }
        return nil
    }
}

struct Author: Codable {
    let name: String
    let birthYear: Int?
    let deathYear: Int?
    
    enum CodingKeys: String, CodingKey {
        case name
        case birthYear = "birth_year"
        case deathYear = "death_year"
    }
}
extension Author: Equatable {}
