//
//  QuizViewMode.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

//import SwiftUI
//
//class QuizViewModel: ObservableObject {
//    @Published var questions: [QuizQuestion]
//    @Published var currentIndex = 0
//    @Published var score = 0
//    @Published var showResult = false
//
//    init(questions: [QuizQuestion]) {
//        self.questions = questions
//    }
//    
//    var currentQuestion: QuizQuestion {
//        questions[currentIndex]
//    }
//    
//    func answer(_ option: String) {
//        if option == currentQuestion.correctAnswer {
//            score += 1
//        }
//        
//        if currentIndex < questions.count - 1 {
//            currentIndex += 1
//        } else {
//            showResult = true
//        }
//    }
//    
//    func restart() {
//        currentIndex = 0
//        score = 0
//        showResult = false
//    }
//}

import SwiftUI
import Foundation

class QuizViewModel: ObservableObject {
    @Published var questions: [QuizQuestion]
    @Published var currentIndex: Int = 0
    @Published var selectedAnswer: String? = nil
    @Published var showResultColor: Bool = false
    
    @Published var scoreCorrect: Int = 0
    @Published var scoreWrong: Int = 0
    
    @Published var finished: Bool = false
    
    init(questions: [QuizQuestion]) {
        self.questions = questions
    }
    
    func selectAnswer(_ option: String) {
        guard selectedAnswer == nil else { return }
        
        selectedAnswer = option
        showResultColor = true
        
        let correct = questions[currentIndex].correctAnswer
        
        if option == correct {
            scoreCorrect += 1
        } else {
            scoreWrong += 1
        }
        
        // avançar para a próxima pergunta
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.nextQuestion()
        }
    }
    
    func nextQuestion() {
        showResultColor = false
        selectedAnswer = nil
        
        if currentIndex + 1 < questions.count {
            currentIndex += 1
        } else {
            finished = true
        }
    }
}
