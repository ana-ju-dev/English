//
//  HomeViewModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.

import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var uiState: HomeUIState = .loading
    
    init() {
        // Simula um "carregamento rápido"
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.uiState = .loaded
        }
    }
}
