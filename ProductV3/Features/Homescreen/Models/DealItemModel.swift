//
//  DealItem.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import Foundation

class DealItemModel: Decodable {

    var id: Int?
    var title: String?
    var image: String?
    var description: String?

    var backgroundColor: String?
    var titleColor: String?
    var sublineColor: String?

    enum CodingKeys: String, CodingKey {

        case id
        case title
        case image
        case description
        case backgroundColor = "background_color"
        case titleColor = "title_color"
        case sublineColor = "subline_color"
    }
}
