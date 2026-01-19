//
//  ContentService.swift
//  GeoCodingTestProject
//
//  Created by Federico Bustos Fierro on 19/01/2026.
//

import Foundation
import CoreNetworking

protocol ContentServiceProtocol {
    func getCity(for searchTerm: String) async throws -> ContentService.ResponseCityDTO?
}

class ContentService: ContentServiceProtocol {
    func getCity(for searchTerm: String) async throws -> ContentService.ResponseCityDTO? {
        let request = Request(urlString: "https://geocoding-api.open-meteo.com/v1/search", method: .get([.init(name: "name", value: searchTerm)]))
        let response = try await HTTPClient.shared.execute(request, responseType: ServiceResponse.self)
        return response.results.first
    }
    
}

class MockedService {
    func getCity(for searchTerm: String) async -> ContentService.ResponseCityDTO? {
        return .mock
    }
}

extension ContentService {
    struct ResponseCityDTO: Codable {
        let name: String
        let longitude: Double
        let latitude: Double
        
        static let mock: ResponseCityDTO = {
            .init(name: "Sample", longitude: 20, latitude: 34)
        }()
    }
    
    struct ServiceResponse: Codable {
        let results: [ResponseCityDTO]
    }
}
