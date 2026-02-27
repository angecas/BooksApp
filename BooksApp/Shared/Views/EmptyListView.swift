//
//  EmptyListView.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 26/02/2026.
//

import SwiftUI

struct EmptyListView: View {

    enum Constants {
        static let opacity: CGFloat = 0.4
   }
    
    @EnvironmentObject var favoritesManager: FavoritesManager

    let placeholderText: String

    var body: some View {

        VStack(alignment: .leading) {
            Text(placeholderText)
                .foregroundStyle(.opacity(Constants.opacity))
        }
    }
}
