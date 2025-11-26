//
//  SplashView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.
//

import SwiftUI

struct SplashView: View {
//    
    @ObservedObject var viewModel: SplashViewModel
    //chamando a logica por tras dos panos
//    
    var body: some View {
        Group {
            switch viewModel.uiState {
            case .loading:
               loadingView() //extension SplashView - ZStack
            case .goToHomeScreen:
                viewModel.homeView()
            }
        }.onAppear(perform: {
        viewModel.onAppear()
        })
    }
}

extension SplashView {
    func loadingView() -> some View{
        ZStack{
            Image("LogoIngles")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(20)
                .background(Color.black)
                .ignoresSafeArea()
        }
    }
}

#Preview {
    let viewModel = SplashViewModel()
    SplashView(viewModel: viewModel)
}
