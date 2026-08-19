//
//  APIService.swift
//  ProductV3
//
//  Created by Design on 18/8/26.
//

import Foundation

class HomeAPIService {

    func fetchHomePage() async throws -> [HomeSectionModel] {

        let urlString =
            HomeAPIConstant.baseURL +
            HomeAPIEndpoint.homePage +
            "?platform=mobile&locale=en"

        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        print("REQUEST URL:")
        print(url.absoluteString)

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 15

        print("STARTING REQUEST...")

        do {

            let (data, response) =
                try await URLSession.shared.data(for: request)

            print("REQUEST FINISHED")

            if let httpResponse = response as? HTTPURLResponse {
                print("HTTP STATUS:", httpResponse.statusCode)
            }

            print("DATA SIZE:", data.count)

            if let json = String(
                data: data,
                encoding: .utf8
            ) {
                print("===== RAW RESPONSE =====")
                print(json)
                print("========================")
            }

            let decoded = try JSONDecoder().decode(
                HomePageResponse.self,
                from: data
            )

            print("JSON DECODING SUCCESS")

            print(
                "TOTAL SECTIONS:",
                decoded.data.sections.count
            )

            return decoded.data.sections

        } catch {

            print("❌ REQUEST ERROR")
            print("Error:", error)
            print("Description:", error.localizedDescription)

            throw error
        }
    }
}
