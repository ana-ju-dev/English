//
//  HomeViewRouter.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.
//

// HomeViewRouter.swift
import SwiftUI

enum HomeViewRouter {
    
    static func makePresentContinuousView() -> some View {
        Numbers()
    }
    
    static func makeSimplePastView() -> some View {
        Present()
    }
    
    static func makePastContinuousView() -> some View {
        ModalVerbs()
    }
}
