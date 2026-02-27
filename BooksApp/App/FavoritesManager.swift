//
//  FavoritesManager.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 26/02/2026.
//

import SwiftUI

@MainActor
final class FavoritesManager: ObservableObject {

    @Published private(set) var favoriteBooks: [Book] = []

    // MARK: - Toggle
    func toggleFavorite(for book: Book) {
        if let index = favoriteBooks.firstIndex(where: { $0.id == book.id }) {
            favoriteBooks.remove(at: index)
        } else {
            favoriteBooks.append(book)
        }
    }

    // MARK: - Check
    func isFavorite(_ id: Int) -> Bool {
        favoriteBooks.contains(where: { $0.id == id })
    }

    // MARK: - Count
    var favoritesCount: Int {
        favoriteBooks.count
    }
}
