//
//  ContentView.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 29/08/25.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        MangaListView(modelContext: modelContext)
    }
}
