//
//  MangaCollection.swift
//  Manga-iOS
//
//  Created by Jorge Luis Rivera Ladino on 28/08/25.
//

import SwiftData

@Model
final class MangaCollection {
    var items: [Manga]

    init(
        items: [Manga],
        //_$backingData: any BackingData<MangaCollection> = MangaCollection.createBackingData()
    ) {
        self.items = items
        //self._$backingData = _$backingData
    }
}
