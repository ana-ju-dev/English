//
//  SentenceModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//

import SwiftUI
import Foundation

struct SentenceModel: Identifiable {
    let id = UUID()
    let correctSentence: String
    let words: [String]
}
