//
//  BooksListView.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 25/02/2026.
//

import SwiftUI

struct BookCard: View {
    
    enum Constants {
        static let horizontalSpacing: CGFloat = 16
        static let bookWidth: CGFloat = 80
        static let bookHeight: CGFloat = 120
        static let opacity: CGFloat = 0.4
        static let heartIconWidth: CGFloat = 24
        static let cardPadding: CGFloat = 2
        static let bookIcon: String = "text.book.closed.fill"
        static let favoriteHeartFilled: String = "heart.fill"
        static let favoriteHeart: String = "heart"
   }

    let book: Book
    @EnvironmentObject var favoritesManager: FavoritesManager

    var body: some View {

        VStack(alignment: .leading) {
            
            HStack(alignment: .top, spacing: Constants.horizontalSpacing) {

                if let coverURL = book.coverUrl {

                    AsyncImage(url: coverURL) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: Constants.bookWidth, height: Constants.bookHeight)

                    } placeholder: {
                        Image(systemName: Constants.bookIcon)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: Constants.bookWidth, height: Constants.bookHeight)
                            .foregroundColor(.gray).opacity(Constants.opacity)
                    }
                }

                VStack(alignment: .leading) {
                    Text(book.title)
                        .font(.headline)
                    Text(book.authorsNames)
                        .font(.caption)
                }

                Spacer()

                Button {
                    favoritesManager.toggleFavorite(for: book)
                } label: {
                    Image(systemName: favoritesManager.isFavorite(book.id) ? Constants.favoriteHeartFilled : Constants.favoriteHeart)
                        .resizable()
                        .frame(width: Constants.heartIconWidth, height: Constants.heartIconWidth)
                        .foregroundColor(favoritesManager.isFavorite(book.id) ? .red : .gray)
                }
                .buttonStyle(BorderlessButtonStyle())
                .contentShape(Rectangle())
            }
        }
        .padding(.all, Constants.cardPadding)
    }
}
