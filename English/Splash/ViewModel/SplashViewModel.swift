//
//  SplashViewModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.

import SwiftUI

class SplashViewModel: ObservableObject {
    
    @Published var uiState: SplashUIState = .loading
    
    func onAppear() {
        
        //testar a resposta antes de ter um banco de dados
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.uiState = .goToHomeScreen
        }
    }
}

extension SplashViewModel {
    func homeView() -> some View {
       SplashViewRouter.makeHomeView()
        }
}

