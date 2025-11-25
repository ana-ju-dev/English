////
////  QuizViewTwo.swift
////  English
////
////  Created by Ana Julia da Cunha Pereira on 22/11/25.
////
//
//import SwiftUI
//
//struct QuizViewTwo: View {
//    @StateObject private var viewModel = QuizViewModelTwo()
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            if viewModel.showResult {
//                Text("Fim do Quiz!")
//                    .font(.largeTitle).bold()
//                
//                Text("Pontuação: \(viewModel.score)/\(viewModel.questions.count)")
//                    .font(.title2)
//                
//                Button("Tentar novamente") {
//                    viewModel.restart()
//                }
//                .padding()
//                .background(.purple.opacity(0.2))
//                .cornerRadius(12)
//                
//            } else {
//                let questionTwo = viewModel.questions[viewModel.currentQuestionIndex]
//                
//                Text(questionTwo.questionTwo)
//                    .font(.title2)
//                    .multilineTextAlignment(.center)
//                    .padding()
//                
//                ForEach(0..<questionTwo.optionsTwo.count, id: \.self) { i in
//                    Button(action: {
//                        viewModel.answer(i)
//                    }) {
//                        Text(questionTwo.optionsTwo[i])
//                            .padding()
//                            .frame(maxWidth: .infinity)
//                            .background(.purple.opacity(0.2))
//                            .cornerRadius(10)
//                    }
//                }
//            }
//        }
//        .padding()
//    }
//}


import SwiftUI

struct QuizViewTwo: View {
    @StateObject private var viewModel = QuizViewModelTwo()
    
    var body: some View {
        VStack(spacing: 20) {
            
            if viewModel.showResult {
                
                Text("Fim do Quiz!")
                    .font(.largeTitle).bold()
                
                Text("Pontuação: \(viewModel.score)/\(viewModel.questions.count)")
                    .font(.title2)
                
                Button("Tentar novamente") {
                    viewModel.restart()
                }
                .padding()
                .background(.white.opacity(0.2))
                .cornerRadius(12)
                
            } else {
                
                let questionTwo = viewModel.questions[viewModel.currentQuestionIndex]
                
                Text(questionTwo.questionTwo)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                
                // LISTA DE BOTÕES
                ForEach(0..<questionTwo.optionsTwo.count, id: \.self) { i in
                    
                    Button(action: {
                        viewModel.answer(i)
                    }) {
                        Text(questionTwo.optionsTwo[i])
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(buttonColor(for: i))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .disabled(viewModel.isAnsweredTwo) // trava após responder
                }
            }
        }
        .padding()
    }
    
    // 🔥 Função que define a cor do botão
    func buttonColor(for index: Int) -> Color {
        
        guard let selected = viewModel.selectedAnswerIndexTwo else {
            return Color.white.opacity(0.2) // cor padrão
        }
        
        let correct = viewModel.questions[viewModel.currentQuestionIndex].correctIndexTwo
        
        // Se for a ESCOLHIDA
        if index == selected {
            return index == correct ? .green.opacity(0.7) : .red.opacity(0.7)
        }
        
        // Se a resposta já foi dada, mostrar a correta
        if viewModel.isAnsweredTwo && index == correct {
            return .green.opacity(0.7)
        }
        
        return Color.purple.opacity(0.2)
    }
}

#Preview {
    QuizViewTwo()
}
