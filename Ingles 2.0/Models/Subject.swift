//
//  Subject.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct ContentTopic: Identifiable {
    let id = UUID()
    let title: String
    let imageName: String
}

struct ContentSection: Identifiable {
    let id = UUID()
    let title: String
    let topics: [ContentTopic]
}

struct Subject: Identifiable {
    let id = UUID()
    let name: String
    let color: Color
    let sections: [ContentSection]
    let questions: [QuizQuestion]    // Quiz da matéria
}
