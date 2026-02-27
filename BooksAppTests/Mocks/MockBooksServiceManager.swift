//
//  MockBooksServiceManager.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

final class MockBooksServiceManager: BooksServiceManagerProtocol {

    var bookResult: Result<Book?, Error>?
    var booksResult: Result<BooksResponse, Error>?
    var requestedPages: [Int?] = []

    var getBookCalled = false

    func getBook(id: Int) async throws -> Book? {
        getBookCalled = true
        return try bookResult!.get()
    }

    func getBooks(page: Int?) async throws -> BooksResponse? {
        requestedPages.append(page)
        guard let result = booksResult else { fatalError() }
        return try result.get()
    }
    
}
