//
//  CategorySectionResponse.swift
//  ProductV3
//
//  Created by Design on 20/8/26.
//

import Foundation

class CategorySectionResponse: Decodable {
    var data: CategorySectionData
}

class CategorySectionData: Decodable {
    var items: [HomeItem]
}
