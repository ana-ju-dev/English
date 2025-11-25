//
//  MemoryGameModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//

import SwiftUI
import Foundation

struct MemoryCard: Identifiable, Equatable {
    let id = UUID()
    let front: String
    let back: String
    var isFlipped: Bool = false
    var isMatched: Bool = false
}

