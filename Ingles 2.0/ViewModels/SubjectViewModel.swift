//
//  SubjectViewModel.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//
import Foundation
import SwiftUI

class SubjectViewModel: ObservableObject {
    @Published var subject: Subject
    @Published var selectedSectionIndex: Int = 0     // controla a aba/parte atual
    
    // Conteúdos organizados por seção → cada seção tem tópicos → cada tópico tem imagem
    @Published var sections: [ContentSection] = []
    
    // Quiz da matéria
    @Published var quizViewModel: QuizViewModel

    init(subject: Subject) {
        self.subject = subject
        
        // carrega as seções e tópicos diretamente do subject
        self.sections = subject.sections
        
        // cria o quiz dessa matéria
        self.quizViewModel = QuizViewModel(questions: subject.questions)
    }
}

