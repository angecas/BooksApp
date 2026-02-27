//
//  BooksEndpointTests.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

final class BooksEndpointTests: XCTestCase {

    func testGetBooksNoPage() {
        let endpoint = BooksEndpoint.getBooks(page: nil)
        
        XCTAssertEqual(endpoint.scheme, "https")
        XCTAssertEqual(endpoint.host, "gutendex.com")
        XCTAssertEqual(endpoint.path, "/books")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertNil(endpoint.queryItems)
    }

    func testGetBooksWithPage() {
        
        let parameter = 2
        let endpoint = BooksEndpoint.getBooks(page: parameter)
        
        XCTAssertEqual(endpoint.scheme, "https")
        XCTAssertEqual(endpoint.host, "gutendex.com")
        XCTAssertEqual(endpoint.path, "/books")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertNotNil(endpoint.queryItems)
        XCTAssertEqual(endpoint.queryItems?.count, 1)
    }

    func testGetBook() {

        let bookId: Int = 123
        let endpoint = BooksEndpoint.getBook(bookId)
        
        XCTAssertEqual(endpoint.scheme, "https")
        XCTAssertEqual(endpoint.host, "gutendex.com")
        XCTAssertEqual(endpoint.path, "/books/123")
        XCTAssertEqual(endpoint.method, .get)
        XCTAssertNil(endpoint.queryItems)
    }
}
