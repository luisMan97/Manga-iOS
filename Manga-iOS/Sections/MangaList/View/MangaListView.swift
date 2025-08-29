//
//  MangaListView.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 14/08/25.
//

import SwiftUI
import SwiftData

struct MangaListView: View {
    @State var manga: MangaResponse?
    @Query private var favorites: [Manga]
    @State private var viewModel: MangaViewModel
    
    init(modelContext: ModelContext) {
        _viewModel = State(initialValue: MangaViewModel(context: modelContext))
    }

    // Estudiar esto
     /*init() async throws {

     }*/

    var body: some View {
        switch viewModel.viewState {
        case .loading: loadingView
        case .error(let error): getErrorView(error: error)
        case .loaded(let mangas): getContentView(mangas: mangas)
        }
    }
}

// MARK: - Private views
private extension MangaListView {
    var loadingView: some View {
        ProgressView()
            .frame(maxWidth: .infinity)
            .listRowSeparator(.hidden)
            .task {
                do {
                    viewModel.manga = try await viewModel.getMangas()
                }
                catch {
                    print("Error: \(error)")
                }
            }
    }

    func getErrorView(error: String) -> some View {
        ContentUnavailableView {
            Label(.noData, systemImage: .icloudSlash)
        } description: {
            Text("\(.loadError): \(error)\n\(.tryAgain)")
        } actions: {
            Button(.retry) { viewModel.viewState = .loading }
                .buttonStyle(.borderedProminent)
        }
        .listRowSeparator(.hidden)
    }

    func getContentView(mangas: [MangaResponse]) -> some View {
        NavigationView {
            List(viewModel.filteredMangas) { manga in
                MangaItemView(
                    manga: manga,
                    isFavorite: viewModel.isFavorite(
                        manga,
                        favorites: favorites
                    ),
                    onFavoriteTapped: {
                        viewModel.toggleFavorite(
                            manga,
                            favorites: favorites
                        )
                    }
                )
                .onTapGesture {
                    self.manga = manga
                }
            }
            .navigationTitle("Mangas")
            .searchable(text: $viewModel.filter)
            .sheet(item: $manga, content: { manga in
                AsyncImage(url: URL(string: manga.mainPicture.replacingOccurrences(of: "\"", with: ""))!) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: UIScreen.main.bounds.width / 2, height: UIScreen.main.bounds.height / 2)
                } placeholder: {

                }
            })
        }
    }
}

// MARK: - L10n Constants
private extension LocalizedStringKey {
    static var noData: LocalizedStringKey { "no.data" }
    static var retry: LocalizedStringKey {  "retry" }
}

private extension String {
    static let loadError = String(localized: "load.error")
    static let tryAgain = String(localized: "try.again")
}

// MARK: - System Image Constants
private extension String {
    static let icloudSlash = "icloud.slash"
}
