//
//  BooksListView.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import SwiftUI

struct BooksListView: View {
    
    @EnvironmentObject var router: RouterPath
    @EnvironmentObject var favoritesManager: FavoritesManager
    @StateObject var booksListViewModel: BooksListViewModel
    
    var body: some View {
        
        VStack {
            if booksListViewModel.books.isEmpty {
                EmptyListView(placeholderText: LocalizedStrings.noBooksFound.localized)
            } else {
                List {
                    
                    ForEach(booksListViewModel.books) { book in
                        BookCard(book: book)
                            .onTapGesture {
                                router.goToBook(id: book.id)
                            }
                            .onAppear {
                                Task {
                                    await booksListViewModel.fetchNextPageIfNeeded(currentBook: book)
                                }
                            }
                            .environmentObject(favoritesManager)
                    }
                    if booksListViewModel.isLoadingMore {
                        HStack {
                            Spacer()
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                            Spacer()
                        }
                        .listRowSeparator(.hidden)
                    }
                }
            }
        }
        .overlay(content: {
            if booksListViewModel.isLoading &&
                booksListViewModel.books.isEmpty {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .blue))
            }
        })
        .padding()
        .navigationTitle(LocalizedStrings.books.localized)
        .task {
            if booksListViewModel.books.isEmpty {
                await booksListViewModel.fetchFirstPage()
            }
        }
        .refreshable {
            await booksListViewModel.fetchFirstPage()
        }
    }
}
