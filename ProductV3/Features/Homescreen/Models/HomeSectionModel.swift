//
//  SectionModel.swift
//  ProductV3
//
//  Created by Design on 18/8/26.
//

import Foundation

class HomePageResponse: Decodable {

    var data: HomePageData
}

class HomePageData: Decodable {

    var sections: [HomeSectionModel]
}

class HomeSectionModel: Decodable {

    var sectionId: Int
    var sectionType: String
    var title: String?
    var items: [HomeItem]?
    var hydrate: String?
    var config: HomeSectionConfig?

    enum CodingKeys: String, CodingKey {

        case sectionId = "section_id"
        case sectionType = "section_type"
        case title
        case items
        case hydrate
        case config
    }

    var displayTitle: String? {
        return config?.styles?.title ?? title
    }
}

class HomeSectionConfig: Decodable {
    var styles: HomeSectionStyles?
}

class HomeSectionStyles: Decodable {
    var title: String?
}
class HomeItem: Decodable {

    var id: Int?
    var title: String?
    var image: String?
    var description: String?
    var price: Double?
    var unit: String?

    enum CodingKeys: String, CodingKey {

        case id
        case title
        case image
        case description
        case price
        case unit
    }
}
