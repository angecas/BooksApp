//
//  BookDetailViewModelTests.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

@MainActor
final class BookDetailViewModelTests: XCTestCase {

    private var mockService: MockBooksServiceManager!
    private var viewModel: BookDetailViewModel!

    private var book: Book!

    override func setUp() async throws {
        mockService = MockBooksServiceManager()
        viewModel = BookDetailViewModel(service: mockService)
        
        book = try MockHelper.loadMockFromJSON(
            named: "Book",
            responseType: Book.self,
            for: BookDetailViewModelTests.self
        )
    }

    override func tearDown() async throws {
        mockService = nil
        viewModel = nil
        book = nil
    }

    func testFetchBookDetailsWithSuccess() async throws {

        mockService.bookResult = .success(book)

        await viewModel.fetchBookDetail(id: book.id)

        XCTAssertTrue(mockService.getBookCalled)
        XCTAssertEqual(viewModel.book, book)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    func testFetchBookDetailsWithFaillure() async {
        let expectedError = URLError(.badServerResponse)
        mockService.bookResult = .failure(expectedError)

        await viewModel.fetchBookDetail(id: 1)

        XCTAssertTrue(mockService.getBookCalled)
        XCTAssertNil(viewModel.book)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
}
