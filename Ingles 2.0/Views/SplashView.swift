//
//  SplashView.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct SplashView: View {
    @ObservedObject var viewModel: SplashViewModel

    var body: some View {
        Group {
            if viewModel.isActive {
                HomeView()
            } else {
                VStack {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(20)
                        .background(Color.white)
                        .ignoresSafeArea()
                }
                .onAppear {
                    viewModel.start()
                }
            }
        }
    }
}

#Preview {
    SplashView(viewModel: SplashViewModel())
}

