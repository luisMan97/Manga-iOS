//
//  FavoritesMangasView.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 29/08/25.
//

import SwiftUI
import SwiftData

struct FavoritesMangasView: View {
    @Query private var mangas: [Manga]

    var body: some View {
        List {
            ForEach(mangas) { item in
                NavigationLink {

                } label: {
                    MangaItemView(
                        manga: item.toDomain(),
                        isFavorite: true,
                        showFavoriteButton: false,
                        onFavoriteTapped: {
                        //add(manga: manga)
                    })
                }
            }
            //.onDelete(perform: deleteItems)
        }
    }
}

#Preview {
    FavoritesMangasView()
}
