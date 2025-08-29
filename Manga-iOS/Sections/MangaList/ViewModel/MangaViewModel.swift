//
//  MangaViewModel.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 28/08/25.
//

import Foundation
import Observation
import SwiftData

enum MangaViewState {
    case loading
    case error(String)
    case loaded([MangaResponse])
}

@Observable
class MangaViewModel {
    var manga: MangaCollectionResponse?
    var filter: String = ""
    var viewState: MangaViewState = .loading

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    var filteredMangas: [MangaResponse] {
        if filter.isEmpty { return manga?.items ?? [] }
        return manga?.items.filter { manga in manga.title.contains(filter) } ?? []
    }

    @MainActor
    func getMangas() async throws -> MangaCollectionResponse {
        let (data, _) = try await URLSession.shared.data(from: URL(string: "https://mymanga-acacademy-5607149ebe3d.herokuapp.com/list/mangas?page=1&per=50")!)
        let mangas = try JSONDecoder().decode(MangaCollectionResponse.self, from: data)
        viewState = .loaded(mangas.items)
        return mangas
    }

    func isFavorite(
        _ manga: MangaResponse,
        favorites: [Manga]
    ) -> Bool {
        favorites.contains(where: { $0.id == manga.id })
    }

    func toggleFavorite(
        _ manga: MangaResponse,
        favorites: [Manga]
    ) {
        if let favorite = favorites.first(where: { $0.id == manga.id }) {
            context.delete(favorite)
        } else {
            add(manga: manga)
        }
    }

    func add(manga: MangaResponse) {
        let newItem = Manga(id: manga.id, mainPicture: manga.mainPicture, title: manga.title)
        context.insert(newItem)
    }
}
