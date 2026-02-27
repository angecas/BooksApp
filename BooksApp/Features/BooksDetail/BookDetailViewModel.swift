//
//  BookDetailViewModel.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 25/02/2026.
//

import SwiftUI

@MainActor
final class BookDetailViewModel: ObservableObject {

    @Published var book: Book?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: BooksServiceManagerProtocol

    init(service: BooksServiceManagerProtocol = BooksServiceManager()) {
        self.service = service
    }

    func fetchBookDetail(id: Int) async {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await service.getBook(id: id)
            book = response
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
