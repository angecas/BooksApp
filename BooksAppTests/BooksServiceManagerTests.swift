//
//  BooksServiceManagerTests.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

final class BooksServiceManagerTests: XCTestCase {

    private var mockService: MockBooksService!
    private var manager: BooksServiceManager!

    override func setUp() {
        super.setUp()
        mockService = MockBooksService()
        manager = BooksServiceManager(fetchService: mockService)
    }

    override func tearDown() {
        mockService = nil
        manager = nil
        super.tearDown()
    }

    func testGetBooksWithSuccess() async throws {

        let expectedResponse = try MockHelper.loadMockFromJSON(
            named: "Books",
            responseType: BooksResponse.self,
            for: BooksServiceManagerTests.self
        )
        
        mockService.booksResult = .success(expectedResponse)
        
        let result = try await manager.getBooks(page: 1)
        
        XCTAssertEqual(result, expectedResponse)
    }

    func testGetBooksWithFailure() async {

        let expectedError = URLError(.badServerResponse)
        mockService.booksResult = .failure(expectedError)

        do {
            _ = try await manager.getBooks(page: 1)
            XCTFail("Expected error but got success")
        } catch {
            XCTAssertEqual(error as? URLError, expectedError)
        }
    }
}
