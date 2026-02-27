//
//  FavoritesManagerTests.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 27/02/2026.
//

import XCTest
@testable import BooksApp

@MainActor
final class FavoritesManagerTests: XCTestCase {

    private var favoritesManager: FavoritesManager!
    private var sampleBook1: Book!
    private var sampleBook2: Book!

    override func setUp() async throws {
        favoritesManager = FavoritesManager()

        sampleBook1 = try MockHelper.loadMockFromJSON(
            named: "Book",
            responseType: Book.self,
            for: FavoritesManagerTests.self
        )

        sampleBook2 = try MockHelper.loadMockFromJSON(
            named: "Book2",
            responseType: Book.self,
            for: FavoritesManagerTests.self
        )
    }

    override func tearDown() async throws {
        favoritesManager = nil
        sampleBook1 = nil
        sampleBook2 = nil
    }

    func testToggleFavoriteBook() {

        XCTAssertEqual(favoritesManager.favoritesCount, 0)
        favoritesManager.toggleFavorite(for: sampleBook1)
        XCTAssertTrue(favoritesManager.isFavorite(sampleBook1.id))
        XCTAssertEqual(favoritesManager.favoritesCount, 1)
        favoritesManager.toggleFavorite(for: sampleBook1)
        XCTAssertFalse(favoritesManager.isFavorite(sampleBook1.id))
        XCTAssertEqual(favoritesManager.favoritesCount, 0)
    }
}
