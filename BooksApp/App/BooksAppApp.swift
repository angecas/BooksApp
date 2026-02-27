//
//  BooksAppApp.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import SwiftUI

@main
struct BooksAppApp: App {

    @State var selectedTab: AppTab = .books
    @StateObject private var booksRouter = RouterPath()
    @StateObject private var favoritesRouter = RouterPath()
    @StateObject private var favoritesStore = FavoritesManager()

    var body: some Scene {

        WindowGroup {

            AppView(
                selectedTab: $selectedTab,
                booksRouter: booksRouter,
                favoritesRouter: favoritesRouter,
                favoritesManager: favoritesStore
            )
        }
    }
}
