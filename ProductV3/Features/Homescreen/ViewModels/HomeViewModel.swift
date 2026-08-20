//
//  HomeViewModel.swift
//  ProductV3
//
//  Created by Design on 19/8/26.
//

import Foundation

class HomeViewModel {

    private let homeAPIService = HomeAPIService()

    private(set) var sections: [HomeSectionModel] = [] 

    func fetchHomePage() async throws {

        sections = try await homeAPIService.fetchHomePage()
    }

    func section(at index: Int) -> HomeSectionModel? {

        guard sections.indices.contains(index) else {
            return nil
        }

        return sections[index]
    }
}
