//
//  SplashViewRouter.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.
//

import SwiftUI

enum SplashViewRouter {
    
    static func makeHomeView() -> some View {
        let viewModel = HomeViewModel()
        return HomeView()
    }
}
