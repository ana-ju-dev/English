//
//  QuizView.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct QuizView: View {
    @ObservedObject var viewModel: QuizViewModel
    @Namespace private var animation
    
    var body: some View {
        if viewModel.finished {
            quizResultView
        } else {
            quizQuestionView
        }
    }
}

extension QuizView {

    // MARK: - TELA DE PERGUNTA
    var quizQuestionView: some View {
        let question = viewModel.questions[viewModel.currentIndex]

        return VStack(spacing: 25) {

            // Barra de progresso
            progressBar

            // Pergunta
            Text(question.question)
                .font(.title2.bold())
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .padding(.top, 10)

            // Cartões das respostas
            VStack(spacing: 15) {
                ForEach(question.options, id: \.self) { option in
                    answerButton(option)
                }
            }
            .padding(.top, 10)

            Spacer()
        }
        .padding()
        .animation(.spring(), value: viewModel.selectedAnswer)
    }

    // MARK: - TELA DE RESULTADO FINAL
    var quizResultView: some View {
        VStack(spacing: 30) {

            Text("Quiz Finalizado!")
                .font(.largeTitle.bold())

            resultCard

            
            // botao meio inutil
            Button(action: {}) {
                Text("Refazer Quiz em breve…")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.yellow.opacity(0.8))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(radius: 4)
            }
            .padding(.horizontal)

            Spacer()
        }
        .padding()
    }

    // MARK: - BOTÃO DE RESPOSTA
    func answerButton(_ option: String) -> some View {
        Button {
            viewModel.selectAnswer(option)
        } label: {
            HStack {
                Text(option)
                    .foregroundColor(.black)
                    .font(.headline)
                Spacer()

                if viewModel.selectedAnswer != nil {
                    if option == viewModel.questions[viewModel.currentIndex].correctAnswer {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    } else if option == viewModel.selectedAnswer {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.red)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(buttonColor(option))
                    .shadow(color: .black.opacity(0.1), radius: 4, y: 2)
            )
        }
        .disabled(viewModel.selectedAnswer != nil)
        .animation(.easeInOut(duration: 0.25), value: viewModel.showResultColor)
    }

    // MARK: - COR DO BOTÃO
    func buttonColor(_ option: String) -> Color {
        guard viewModel.showResultColor else {
            return Color(.systemGray6)
        }

        if option == viewModel.questions[viewModel.currentIndex].correctAnswer {
            return Color.green.opacity(0.25)
        }

        if option == viewModel.selectedAnswer {
            return Color.red.opacity(0.25)
        }

        return Color(.systemGray6)
    }

    // MARK: - CARTÃO DE RESULTADO
    var resultCard: some View {
        let total = viewModel.scoreCorrect + viewModel.scoreWrong
        let percent = Int((Double(viewModel.scoreCorrect) / Double(total)) * 100)

        return VStack(spacing: 15) {
            Text("Acertos: \(viewModel.scoreCorrect)")
                .font(.title2)
                .foregroundColor(.green)

            Text("Erros: \(viewModel.scoreWrong)")
                .font(.title2)
                .foregroundColor(.red)

            Text("Aproveitamento: \(percent)%")
                .font(.title3.bold())
                .padding(.top)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.6))
                .shadow(radius: 6)
        )
        .padding(.horizontal)
    }

    // MARK: - BARRA DE PROGRESSO
    var progressBar: some View {
        let progress = Double(viewModel.currentIndex + 1) / Double(viewModel.questions.count)

        return ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray.opacity(0.2))
                .frame(height: 12)

            RoundedRectangle(cornerRadius: 10)
                .fill(Color.green.opacity(0.8))
                .frame(width: UIScreen.main.bounds.width * 0.9 * progress, height: 12)
                .animation(.spring(), value: viewModel.currentIndex)
        }
        .padding(.vertical, 10)
    }
}

#Preview {
    let mockQuestions = [
        QuizQuestion(question: "He ___ soccer.", options: ["play", "plays"], correctAnswer: "plays"),
        QuizQuestion(question: "I ___ happy.", options: ["am", "is"], correctAnswer: "am")
    ]
    
    let vm = QuizViewModel(questions: mockQuestions)
    
    QuizView(viewModel: vm)
}
