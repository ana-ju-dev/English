////
////  QuizViewModel.swift
////  English
////
////  Created by Ana Julia da Cunha Pereira on 22/11/25.
////
//
//import SwiftUI
//
//class QuizViewModel: ObservableObject {
//    @Published var currentQuestionIndex = 0
//    @Published var score = 0
//    @Published var showResult = false
//    
//    let questions: [QuizQuestionOne] = [
//        QuizQuestionOne(
//            question: "Qual modal verb expressa habilidade no passado?",
//            options: ["Could", "Must", "Can", "Should"],
//            correctIndex: 0
//        ),
//        QuizQuestionOne(
//            question: "Se você precisa dar um conselho ou recomendação forte a um amigo, qual modal é o mais apropriado na frase 'You ______ eat more vegetables'?",
//            options: [
//                "Must",
//                "Should",
//                "Might",
//                "Can"
//            ],
//            correctIndex: 1
//        ),
//        QuizQuestionOne(
//            question: "Como se forma a negativa com um verbo modal?",
//            options: [
//                "Usando 'don't' ou 'doesn't' antes do modal.",
//                "Colocando o modal no passado.",
//                "Adicionando 'not' diretamente após o modal",
//                "Trocando a ordem do modal com o verbo principal."
//            ],
//            correctIndex: 2
//        )
//    ]
//    
//    func answer(_ index: Int) {
//        if index == questions[currentQuestionIndex].correctIndex {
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
//  QuizViewModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

class QuizViewModel: ObservableObject {
    @Published var currentQuestionIndex = 0
    @Published var score = 0
    @Published var showResult = false
    
    // 🔥 NOVO — guarda qual resposta o usuário escolheu
    @Published var selectedAnswerIndex: Int? = nil
    
    // 🔥 NOVO — impede clicar mais de uma vez
    @Published var isAnswered = false
    
    let questions: [QuizQuestionOne] = [
        QuizQuestionOne(
            question: "Qual modal verb expressa habilidade no passado?",
            options: ["Could", "Must", "Can", "Should"],
            correctIndex: 0
        ),
        QuizQuestionOne(
            question: "Se você precisa dar um conselho ou recomendação forte a um amigo, qual modal é o mais apropriado na frase 'You ______ eat more vegetables'?",
            options: [
                "Must",
                "Should",
                "Might",
                "Can"
            ],
            correctIndex: 1
        ),
        QuizQuestionOne(
            question: "Como se forma a negativa com um verbo modal?",
            options: [
                "Usando 'don't' ou 'doesn't' antes do modal.",
                "Colocando o modal no passado.",
                "Adicionando 'not' diretamente após o modal",
                "Trocando a ordem do modal com o verbo principal."
            ],
            correctIndex: 2
        )
    ]
    
    // 🔥 Função atualizada para mostrar certo/errado
    func answer(_ index: Int) {
        // evita clicar mais de uma vez
        guard !isAnswered else { return }
        
        selectedAnswerIndex = index
        isAnswered = true
        
        // verifica acerto
        if index == questions[currentQuestionIndex].correctIndex {
            score += 1
        }
        
        // muda de pergunta depois de 1.2s
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            self.goToNextQuestion()
        }
    }
    
    // 🔥 vai para a próxima pergunta
    func goToNextQuestion() {
        selectedAnswerIndex = nil
        isAnswered = false
        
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
        
        selectedAnswerIndex = nil
        isAnswered = false
    }
}
