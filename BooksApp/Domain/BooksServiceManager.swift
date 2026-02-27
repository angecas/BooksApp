//
//  BooksServiceManager.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import Foundation

protocol BooksServiceManagerProtocol {

    func getBooks(page: Int?) async throws -> BooksResponse?
    func getBook(id: Int) async throws -> Book?
}

final class BooksServiceManager: BooksServiceManagerProtocol {
    private let fetchService: BooksServiceProtocol

    init(fetchService: BooksServiceProtocol = BooksService()) {
        self.fetchService = fetchService
    }

    func getBooks(page: Int? = nil) async throws -> BooksResponse? {

        try await fetchService.getBooks(page: page)
    }

    func getBook(id: Int) async throws -> Book? {

        do {
            let book = try await fetchService.getBook(id: id)
            return book
        } catch {
            throw error
        }
    }
}
