////
////  QuizViewModel.swift
////  English
////
////  Created by Ana Julia da Cunha Pereira on 22/11/25.
////
//
//import SwiftUI
//
//class QuizViewModelTwo: ObservableObject {
//    @Published var currentQuestionIndex = 0
//    @Published var score = 0
//    @Published var showResult = false
//    
//    let questions: [QuizQuestionTwo] = [
//        QuizQuestionTwo(
//            questionTwo: "Qual é a forma correta do Past Continuous?",
//            optionsTwo: ["Was + verb-ing", "Had + verb-ed", "Do + verb", "Will + verb"],
//            correctIndexTwo: 0
//        ),
//        QuizQuestionTwo(
//            questionTwo: "Qual frase está correta?",
//            optionsTwo: [
//                "I was play football.",
//                "I was playing football.",
//                "I am playing football yesterday.",
//                "I playing football."
//            ],
//            correctIndexTwo: 1
//        ),
//        QuizQuestionTwo(
//            questionTwo: "Qual é o uso principal do Past Continuous?",
//            optionsTwo: [
//                "Ações futuras planejadas",
//                "Hábito no passado",
//                "Ação que estava acontecendo no passado",
//                "Opiniões"
//            ],
//            correctIndexTwo: 2
//        )
//    ]
//    
//    func answer(_ index: Int) {
//        if index == questions[currentQuestionIndex].correctIndexTwo {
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


//  QuizViewModelTwo.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

class QuizViewModelTwo: ObservableObject {
    @Published var currentQuestionIndex = 0
    @Published var score = 0
    @Published var showResult = false
    
    // 🔥 NOVO — guarda qual resposta foi escolhida
    @Published var selectedAnswerIndexTwo: Int? = nil
    
    // 🔥 NOVO — evita múltiplos cliques
    @Published var isAnsweredTwo = false
    
    let questions: [QuizQuestionTwo] = [
        QuizQuestionTwo(
            questionTwo: "Qual é a estrutura correta para formar frases no tempo verbal Present Perfect Continuous?",
            optionsTwo: ["Sujeito + have/has + verbo principal no Past Participle.", "Sujeito + did + verbo principal com -ing.", "Sujeito + have/has + been + verbo principal com -ing.", "Sujeito + be (am/is/are) + verbo principal com -ing."],
            correctIndexTwo: 2
        ),
        QuizQuestionTwo(
            questionTwo: "O Present Perfect Continuous é usado principalmente para descrever qual tipo de ação?",
            optionsTwo: [
                "Ações completamente finalizadas no passado, sem conexão com o presente.",
                "Ações habituais ou fatos gerais no presente.",
                "Ações que começaram no passado e continuam em andamento no presente.",
                "Ações futuras que dependem de uma condição."
            ],
            correctIndexTwo: 2
        ),
        QuizQuestionTwo(
            questionTwo: "Qual das seguintes frases exemplifica o uso de uma ação que acabou de ocorrer e tem um efeito visível no presente?",
            optionsTwo: [
                "He is tired because he has been running.",
                "She studies English every day.",
                "I have worked here for ten years.",
                "They will travel next week."
            ],
            correctIndexTwo: 0
        )
    ]
    
    // 🔥 Função atualizada com resposta certa/errada
    func answer(_ index: Int) {
        guard !isAnsweredTwo else { return }
        
        selectedAnswerIndexTwo = index
        isAnsweredTwo = true
        
        if index == questions[currentQuestionIndex].correctIndexTwo {
            score += 1
        }
        
        // avança depois de 1.2s
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            self.goToNextQuestion()
        }
    }
    
    func goToNextQuestion() {
        selectedAnswerIndexTwo = nil
        isAnsweredTwo = false
        
        if currentQuestionIndex + 1 < questions.count {
            currentQuestionIndex += 1
        } else {
            showResult = true
        }
    }
    
    func restart() {
        currentQuestionIndex = 0
        score = 0
        showResult = false
        selectedAnswerIndexTwo = nil
        isAnsweredTwo = false
    }
}
