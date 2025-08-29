//
//  Manga.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 28/08/25.
//

import SwiftData

@Model
final class Manga {
    var id: Int
    var mainPicture: String
    var title: String

    init(
        id: Int,
        mainPicture: String,
        title: String,
        //_$backingData: any BackingData<Manga> = Manga.createBackingData()
    ) {
        self.id = id
        self.mainPicture = mainPicture
        self.title = title
        //self._$backingData = _$backingData
    }
}

extension Manga {
    func toDomain() -> MangaResponse {
        .init(
            id: id,
            mainPicture: mainPicture,
            title: title
        )
    }
}
