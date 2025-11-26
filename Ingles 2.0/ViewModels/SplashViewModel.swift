//
//  SplashViewModel.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//
 
import SwiftUI
import Foundation

class SplashViewModel: ObservableObject {
    @Published var isActive: Bool = false

    func start() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                self.isActive = true
            }
        }
    }
}
