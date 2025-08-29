//
//  Manga_iOSApp.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 14/08/25.
//

import SwiftUI
import SwiftData

@main
struct Manga_iOSApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            MangaCollection.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            TabView {
                Tab(
                    "Mangas",
                    systemImage: "person.fill"
                ) {
                    ContentView()
                }

                Tab(
                    "Favoritos",
                    systemImage: "person.fill"
                ) {
                    FavoritesMangasView()
                }
            }

        }
        .modelContainer(sharedModelContainer)
    }
}
