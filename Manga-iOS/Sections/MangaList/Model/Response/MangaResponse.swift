//
//  MangaResponse.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 28/08/25.
//

struct MangaResponse: Codable, Identifiable {
    var id: Int
    var mainPicture: String
    var title: String
}
