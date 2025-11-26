import SwiftUI

struct QuizViewThree: View {
    @StateObject private var viewModel = QuizViewModelThree()
    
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
                
                let questionThree = viewModel.questions[viewModel.currentQuestionIndex]
                
                Text(questionThree.questionThree)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                
                ForEach(0..<questionThree.optionsThree.count, id: \.self) { i in
                    
                    Button(action: {
                        viewModel.answer(i)
                    }) {
                        Text(questionThree.optionsThree[i])
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(buttonColor(for: i))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .disabled(viewModel.isAnsweredThree) // trava após responder
                }
            }
        }
        .padding()
    }
    
    // 🔥 Função que define a cor do botão
    func buttonColor(for index: Int) -> Color {
        guard let selected = viewModel.selectedAnswerIndexThree else {
            return Color.white.opacity(0.2) // cor padrão
        }
        
        let correct = viewModel.questions[viewModel.currentQuestionIndex].correctIndexThree
        
        // Se for a ESCOLHIDA
        if index == selected {
            return index == correct ? .green.opacity(0.7) : .red.opacity(0.7)
        }
        
        // Se a resposta já foi dada, mostrar a correta
        if viewModel.isAnsweredThree && index == correct {
            return .green.opacity(0.7)
        }
        
        return Color.purple.opacity(0.2)
    }
}

#Preview {
    QuizViewThree()
}
