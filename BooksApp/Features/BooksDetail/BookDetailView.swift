//
//  BookDetailView.swift
//  BooksApp
//
//  Created by Angélica Rodrigues on 24/02/2026.
//

import SwiftUI

struct BookDetailView: View {
    
    enum Constants {
        static let verticalSpacing: CGFloat = 16
        static let width: CGFloat = 120
        static let height: CGFloat = 180
        static let opacity: CGFloat = 0.4
   }

    @Environment(\.openURL) private var openURL
    let bookID: Int
    @StateObject var bookDetailViewModel: BookDetailViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: Constants.verticalSpacing) {
                Text(bookDetailViewModel.book?.title ?? "")
                    .font(.largeTitle)
                    .bold()
                
                AsyncImage(url: bookDetailViewModel.book?.coverUrl) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: Constants.width, height: Constants.height)
                    
                } placeholder: {
                    Rectangle()
                        .fill(Color.gray.opacity(Constants.opacity))
                        .frame(width: Constants.width, height: Constants.height)
                    .overlay(ProgressView())
                }
                .onTapGesture {
                    if let textUrl = bookDetailViewModel.book?.textUrl {
                        openURL(textUrl)
                    }
                }
                                
                Text(bookDetailViewModel.book?.summariesString ?? "")
                    .foregroundColor(.gray)
                Spacer()
            }
        }
        .padding()
        .overlay(content: {
            ProgressView()
                  .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                  .opacity(bookDetailViewModel.isLoading ? 1 : 0)
        })

        .onAppear() {
            Task {
                await self.bookDetailViewModel.fetchBookDetail(id: bookID)
            }
        }
    }
}
