//
//  Ingles_2_0App.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

@main
struct Ingles_2_0App: App {
    @StateObject var splashVM = SplashViewModel()

    var body: some Scene {
        WindowGroup {
            SplashView(viewModel: splashVM)
        }
    }
}

