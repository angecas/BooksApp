//
//  BooksListViewModel.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 25/02/2026.
//

import SwiftUI

@MainActor
final class BooksListViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var isLoadingMore = false
    @Published var errorMessage: String?
    @Published var totalCount = 0
    
    private let service: BooksServiceManagerProtocol
    private var currentPage: Int?

    private var hasMoreBooks: Bool {
        books.count < totalCount
    }

    init(service: BooksServiceManagerProtocol = BooksServiceManager()) {
        self.service = service
    }

    func fetchFirstPage() async {
        books = []
        currentPage = nil

        await loadFirstPage()
    }

    func fetchNextPageIfNeeded(currentBook book: Book) async {
        guard let lastBook = books.last,
              lastBook.id == book.id,
              hasMoreBooks,
              !isLoading,
              !isLoadingMore,
              currentPage != nil else {
            return
        }
        
        await loadNextPage()
    }
    
    private func loadFirstPage() async {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            let response = try await service.getBooks(page: nil)
            currentPage = 1
            handleResponse(response)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    private func loadNextPage() async {
        guard !isLoadingMore,
              hasMoreBooks,
              let currentPage = currentPage else { return }
        
        isLoadingMore = true
        defer { isLoadingMore = false }
        
        let nextPage = currentPage + 1

        do {
            let response = try await service.getBooks(page: nextPage)
            self.currentPage = nextPage
            handleResponse(response)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func handleResponse(_ response: BooksResponse?) {
        guard let response = response else { return }

        books.append(contentsOf: response.results)
        totalCount = response.count
    }
}
