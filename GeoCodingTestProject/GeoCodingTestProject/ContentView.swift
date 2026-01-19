//
//  ContentView.swift
//  GeoCodingTestProject
//
//  Created by Federico Bustos Fierro on 19/01/2026.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var viewModel: ContentViewModel = .init()
    
    var body: some View {
        VStack {
            TextField("Search:", text: $viewModel.searchTerm)
            switch viewModel.contentViewState {
            case .idle:
                EmptyView()
            case .loading:
                ProgressView()
            case .loadedWithNoResults:
                Text("No results found!")
            case let .loaded(city):
                Text("City found:\n\(city.name)")
            case let .loadedWithError(error):
                Text("Service failed! Error: \(error.localizedDescription)")
            }
        }
        .padding()
        .onAppear(perform: viewModel.setUpSubscribers)
    }
}
