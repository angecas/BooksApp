//
//  LocalizedKeys.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 26/02/2026.
//

import Foundation
import SwiftUI

public enum LocalizedStrings: String {
    
    case books = "books"
    case favorites = "favorites"
    case noBooksFound = "no-books-found"
    case noFavoritesFound = "no-favorites-found"
    
    var localized: String {
        NSLocalizedString(self.rawValue, comment: "")
    }
}
