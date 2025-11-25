//
//  EnglishApp.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.
//

import SwiftUI

@main
struct EnglishApp: App {
    var body: some Scene {
        WindowGroup {
                //ligscao da logica por tras da SplashViewModel
                SplashView(viewModel: SplashViewModel())
        }
    }
}
