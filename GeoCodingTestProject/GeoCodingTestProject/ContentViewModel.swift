//
//  ContentViewModel.swift
//  GeoCodingTestProject
//
//  Created by Federico Bustos Fierro on 19/01/2026.
//

import SwiftUI
import Combine
import CoreNetworking

class ContentViewModel: ObservableObject {
    
    enum ContentViewState {
        case idle
        case loading
        case loaded(CityModel)
        case loadedWithNoResults
        case loadedWithError(Error)
    }
    
    struct CityModel {
        let name: String
        let temperature: Double
        
        init(responseDTO: ContentService.ResponseCityDTO) {
            name = responseDTO.name
            //TODO: parse from other object
            temperature = 33
        }
    }
    
    
    @Published var contentViewState: ContentViewState = .idle
    @Published var searchTerm: String = ""
    
    let service: ContentServiceProtocol
    
    init(service: ContentServiceProtocol = ContentService()) {
        self.service = service
    }
    
    var subscribers: [AnyCancellable] = []

    func setUpSubscribers() {
        $searchTerm
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .sink { newValue in
                self.update(with: newValue)
        }
        .store(in: &subscribers)
    }
    
    func update(with searchTerm: String) {
        Task {
            self.contentViewState = .loading
            do {
                let response = try await self.service.getCity(for: searchTerm)
                //TODO: call second temperature service
                if let citydto = response {
                    let cityModel = CityModel(responseDTO: citydto)
                    self.contentViewState = .loaded(cityModel)
                } else {
                    self.contentViewState = .loadedWithNoResults
                }
            } catch {
                self.contentViewState = .loadedWithError(error)
            }
        }
    }
}

struct Dependencies {
    
}
