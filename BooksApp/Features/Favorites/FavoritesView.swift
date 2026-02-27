//
//  FavoritesView.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject var router: RouterPath
    @EnvironmentObject var favoritesManager: FavoritesManager
    @EnvironmentObject var booksListViewModel: BooksListViewModel
    
    var body: some View {
        
        VStack {
            if favoritesManager.favoriteBooks.isEmpty {
                EmptyListView(placeholderText: LocalizedStrings.noFavoritesFound.localized)
            } else {
                
                List {
                    ForEach(favoritesManager.favoriteBooks) { book in
                        BookCard(book: book)
                            .onTapGesture {
                                router.goToBook(id: book.id)
                            }
                    }
                }
            }
        }
        .navigationTitle(LocalizedStrings.favorites.localized)
        
    }
}
