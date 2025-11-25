////
////  QuizViewModelThree.swift
////  English
////
////  Created by Ana Julia da Cunha Pereira on 22/11/25.
////
//
//import SwiftUI
//
//class QuizViewModelThree: ObservableObject {
//    @Published var currentQuestionIndex = 0
//    @Published var score = 0
//    @Published var showResult = false
//    
//    let questions: [QuizQuestionThree] = [
//        QuizQuestionThree(
//            questionThree: "Qual é a forma correta do Past Continuous?",
//            optionsThree: ["Was + verb-ing", "Had + verb-ed", "Do + verb", "Will + verb"],
//            correctIndexThree: 0
//        ),
//        QuizQuestionThree(
//            questionThree: "Qual frase está correta?",
//            optionsThree: [
//                "I was play football.",
//                "I was playing football.",
//                "I am playing football yesterday.",
//                "I playing football."
//            ],
//            correctIndexThree: 1
//        ),
//        QuizQuestionThree(
//            questionThree: "Qual é o uso principal do Past Continuous?",
//            optionsThree: [
//                "Ações futuras planejadas",
//                "Hábito no passado",
//                "Ação que estava acontecendo no passado",
//                "Opiniões"
//            ],
//            correctIndexThree: 2
//        )
//    ]
//    
//    func answer(_ index: Int) {
//        if index == questions[currentQuestionIndex].correctIndexThree{
//            score += 1
//        }
//        
//        if currentQuestionIndex + 1 < questions.count {
//            currentQuestionIndex += 1
//        } else {
//            showResult = true
//        }
//    }
//    
//    func restart() {
//        currentQuestionIndex = 0
//        score = 0
//        showResult = false
//    }
//}


//
//  QuizViewModelThree.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

class QuizViewModelThree: ObservableObject {
    @Published var currentQuestionIndex = 0
    @Published var score = 0
    @Published var showResult = false
    
    // 🔥 guarda a resposta selecionada
    @Published var selectedAnswerIndexThree: Int? = nil
    
    // 🔥 impede múltiplos cliques
    @Published var isAnsweredThree = false
    
    let questions: [QuizQuestionThree] = [
        QuizQuestionThree(
            questionThree: "Qual é a principal função dos Números Cardinais?",
            optionsThree: [
                "Expressar datas e aniversários.",
                "PIndicar a ordem em uma sequência (1º, 2º, 3º).",
                "Nomear frações e decimais.",
                "Expressar a quantidade ou o total de algo (um, dois, três)."
            ],
            correctIndexThree: 3
        ),
        QuizQuestionThree(
            questionThree: "O número ordinal 3rd é a abreviatura de qual palavra?",
            optionsThree: [
                "Thirteenth",
                "Third",
                "Thirsty",
                "Three"
            ],
            correctIndexThree: 1
        ),
        QuizQuestionThree(
            questionThree: "O número ordinal 20th é escrito como:",
            optionsThree: [
                "Twentie",
                "Twentieth",
                "Twenty-eth",
                "Twentyth"
            ],
            correctIndexThree: 1
        )
    ]
    
    // 🔥 função para responder
    func answer(_ index: Int) {
        guard !isAnsweredThree else { return }
        
        selectedAnswerIndexThree = index
        isAnsweredThree = true
        
        if index == questions[currentQuestionIndex].correctIndexThree {
            score += 1
        }
        
        // avança automaticamente
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            self.goToNextQuestion()
        }
    }
    
    // 🔥 próxima pergunta
    func goToNextQuestion() {
        selectedAnswerIndexThree = nil
        isAnsweredThree = false
        
        if currentQuestionIndex + 1 < questions.count {
            currentQuestionIndex += 1
        } else {
            showResult = true
        }
    }
    
    // 🔥 reiniciar quiz
    func restart() {
        currentQuestionIndex = 0
        score = 0
        showResult = false
        selectedAnswerIndexThree = nil
        isAnsweredThree = false
    }
}
