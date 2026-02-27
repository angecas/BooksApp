//
//  RouterDestination.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import SwiftUI

enum RouterDestination: Hashable {
    case books
    case favorites
    case book(id: Int)
}

@MainActor
class RouterPath: ObservableObject {
    @Published var path: [RouterDestination] = []

    // MARK: - Navigation actions
    func goToBooks() {
        path.append(.books)
    }

    func goToFavorites() {
        path.append(.favorites)
    }

    func goToBook(id: Int) {
        path.append(.book(id: id))
    }

    func goToMainApp(tab: AppTab) {
        path.removeAll()
    }

    func pop() {
        _ = path.popLast()
    }

    func reset() {
        path.removeAll()
    }
}
