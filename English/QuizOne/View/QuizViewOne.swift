//
//  QuizView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//
//
//import SwiftUI
//
//struct QuizViewOne: View {
//    @StateObject private var viewModel = QuizViewModel()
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
//                let question = viewModel.questions[viewModel.currentQuestionIndex]
//                
//                Text(question.question)
//                    .font(.title2)
//                    .multilineTextAlignment(.center)
//                    .padding()
//                
//                ForEach(0..<question.options.count, id: \.self) { i in
//                    Button(action: {
//                        viewModel.answer(i)
//                    }) {
//                        Text(question.options[i])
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

struct QuizViewOne: View {
    @StateObject private var viewModel = QuizViewModel()
    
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
                
                let question = viewModel.questions[viewModel.currentQuestionIndex]
                
                Text(question.question)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                
                // LISTA DE BOTÕES
                ForEach(0..<question.options.count, id: \.self) { i in
                    
                    Button(action: {
                        viewModel.answer(i)
                    }) {
                        Text(question.options[i])
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(buttonColor(for: i))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .disabled(viewModel.isAnswered)  // 🔥 trava após escolher
                }
            }
        }
        .padding()
    }
    
    // 🔥 Função que define a cor do botão (correto/errado)
    func buttonColor(for index: Int) -> Color {
        
        guard let selected = viewModel.selectedAnswerIndex else {
            return Color.white.opacity(0.2) // cor padrão
        }
        
        let correct = viewModel.questions[viewModel.currentQuestionIndex].correctIndex
        
        // Se for a ESCOLHIDA
        if index == selected {
            return index == correct ? .green.opacity(0.7) : .red.opacity(0.7)
        }
        
        // Se a resposta já foi dada, mostrar a correta
        if viewModel.isAnswered && index == correct {
            return .green.opacity(0.7)
        }
        
        return Color.purple.opacity(0.2)
    }
}

#Preview {
    QuizViewOne()
}
