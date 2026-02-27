//
//  MockBooksService.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

final class MockBooksService: BooksServiceProtocol {
        
    var booksResult: Result<BooksResponse?, Error>?
    var bookResult: Result<Book?, Error>?
    
    func getBooks(page: Int?) async throws -> BooksResponse? {
        return try booksResult!.get()
    }
    
    func getBook(id: Int) async throws -> Book? {
        return try bookResult!.get()
    }
}
