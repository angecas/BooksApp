//
//  BooksListViewModelTests.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

@MainActor
final class BooksListViewModelTests: XCTestCase {
    
    private var mockService: MockBooksServiceManager!
    private var viewModel: BooksListViewModel!
    
    override func setUp() {
        super.setUp()
        mockService = MockBooksServiceManager()
        viewModel = BooksListViewModel(service: mockService)
    }
    
    override func tearDown() {
        mockService = nil
        viewModel = nil
        super.tearDown()
    }
        
    func testFirstPageWithSuccess() async throws {
        let book = try MockHelper.loadMockFromJSON(
            named: "Book",
            responseType: Book.self,
            for: BooksListViewModelTests.self
        )
        
        let response = BooksResponse(
            count: 1,
            next: nil,
            previous: nil,
            results: [book]
        )
        
        mockService.booksResult = .success(response)
        await viewModel.fetchFirstPage()
        
        XCTAssertEqual(viewModel.books, [book])
        XCTAssertEqual(viewModel.totalCount, 1)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
    
    func testFetchFirstPageWithFaillure() async {
        mockService.booksResult = .failure(URLError(.badServerResponse))
        await viewModel.fetchFirstPage()
        
        XCTAssertTrue(viewModel.books.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }
        
    func testLoadsMoreBooks() async throws {

        let firstBook = try MockHelper.loadMockFromJSON(
            named: "Book",
            responseType: Book.self,
            for: BooksListViewModelTests.self
        )
        
        let firstResponse = BooksResponse(
            count: 2,
            next: "page2",
            previous: nil,
            results: [firstBook]
        )
        
        mockService.booksResult = .success(firstResponse)
        await viewModel.fetchFirstPage()
        
        let secondBook = try MockHelper.loadMockFromJSON(
            named: "Book2",
            responseType: Book.self,
            for: BooksListViewModelTests.self
        )
        
        let secondResponse = BooksResponse(
            count: 2,
            next: nil,
            previous: nil,
            results: [secondBook]
        )
        
        mockService.booksResult = .success(secondResponse)
        await viewModel.fetchNextPageIfNeeded(currentBook: firstBook)
        
        XCTAssertEqual(viewModel.books.count, 2)
        XCTAssertEqual(viewModel.books.last?.id, secondBook.id)
    }
    
    func testDoesNotloadMoreBooks() async throws {

        let firstBook = try MockHelper.loadMockFromJSON(
            named: "Book",
            responseType: Book.self,
            for: BooksListViewModelTests.self
        )
        
        let firstResponse = BooksResponse(
            count: 2,
            next: "page2",
            previous: nil,
            results: [firstBook]
        )
        
        mockService.booksResult = .success(firstResponse)
        await viewModel.fetchFirstPage()
        
        let secondBook = try MockHelper.loadMockFromJSON(
            named: "Book2",
            responseType: Book.self,
            for: BooksListViewModelTests.self
        )
        
        let secondResponse = BooksResponse(
            count: 2,
            next: nil,
            previous: nil,
            results: [secondBook]
        )
        
        mockService.booksResult = .success(secondResponse)
        await viewModel.fetchNextPageIfNeeded(currentBook: secondBook)
        
        XCTAssertEqual(viewModel.books.count, 1)
        XCTAssertNotEqual(viewModel.books.last?.id, secondBook.id)
    }
}
