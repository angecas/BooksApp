//
//  AppView.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import AVFoundation
import SwiftUI
import AVFoundation
import CoreData

@MainActor
struct AppView: View {
    
     enum Constants {
         static let tabBookIcon: String = "book"
         static let tabHeartIcon: String = "heart.fill"
    }

    @Binding var selectedTab: AppTab

    @ObservedObject var booksRouter: RouterPath
    @ObservedObject var favoritesRouter: RouterPath
    @ObservedObject var favoritesManager: FavoritesManager

  var body: some View {
      
    TabView(selection: $selectedTab) {
        
        NavigationStack(path: $booksRouter.path) {

            BooksListView(booksListViewModel: BooksListViewModel())
                .navigationDestination(for: RouterDestination.self) { destination in
                    switch destination {
                    case .book(let id):
                        BookDetailView(bookID: id,
                                       bookDetailViewModel: BookDetailViewModel())
                    default:
                        EmptyView()
                    }
                }
        }
        .tabItem { Label(LocalizedStrings.books.localized, systemImage: Constants.tabBookIcon) }
        .tag(AppTab.books)
        .environmentObject(booksRouter)
        .environmentObject(favoritesManager)

        NavigationStack(path: $favoritesRouter.path) {
            FavoritesView()
                .navigationDestination(for: RouterDestination.self) { destination in
                    switch destination {
                    case .book(let id):
                        BookDetailView(bookID: id,
                                       bookDetailViewModel: BookDetailViewModel())
                    default:
                        EmptyView()
                    }
                }
        }
        .tabItem { Label(LocalizedStrings.books.localized, systemImage: Constants.tabHeartIcon) }
        .tag(AppTab.favorites)
        .environmentObject(favoritesRouter)
        .environmentObject(favoritesManager)
    }
  }
}

import Foundation

enum AppTab: Hashable {
  case books
  case favorites

  var id: String {
    switch self {
    case .books: "books"
    case .favorites: "Favorites"
    }
  }
}
