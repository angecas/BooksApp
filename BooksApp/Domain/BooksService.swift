//
//  FetchServiceProtocol.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import Foundation

protocol BooksServiceProtocol {
    func getBooks(page: Int?) async throws -> BooksResponse?
    func getBook(id: Int) async throws -> Book?
}

final class BooksService: BooksServiceProtocol {
    private let client: APIClientProtocol
    
    init(client: APIClientProtocol = APIClient()) {
        self.client = client
    }
    
    func getBooks(page: Int?) async throws -> BooksResponse? {
        try await client.performRequest(BooksEndpoint.getBooks(page: page))
    }
    
    func getBook(id: Int) async throws -> Book? {
        try await client.performRequest(BooksEndpoint.getBook(id))
    }
}
