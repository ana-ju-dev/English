//  Untitled.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//
import SwiftUI

struct SubjectDetailView: View {
    let subject: Subject
    @StateObject private var viewModel: QuizViewModel

    init(subject: Subject) {
        self.subject = subject
        _viewModel = StateObject(wrappedValue: QuizViewModel(questions: subject.questions))
    }

    var body: some View {
        VStack(spacing: 24) {
            
            // Título
            Text(subject.name)
                .font(.largeTitle.bold())
                .foregroundColor(subject.color)
                .padding(.top, 10)

            // Abas
            TabView {
                
                // Parte 1
                contentTab(title: "Conteúdo 1", imageName: "conteudo1_\(subject.id.uuidString)")
                    .tabItem { Label("Parte 1", systemImage: "doc.text") }

                // Parte 2
                contentTab(title: "Conteúdo 2", imageName: "conteudo2_\(subject.id.uuidString)")
                    .tabItem { Label("Parte 2", systemImage: "doc.text.magnifyingglass") }

                // Parte 3
                contentTab(title: "Conteúdo 3", imageName: "conteudo3_\(subject.id.uuidString)")
                    .tabItem { Label("Parte 3", systemImage: "book") }

                // Quiz
                QuizView(viewModel: viewModel)
                    .tabItem { Label("Quiz", systemImage: "questionmark.circle") }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
            .frame(maxHeight: .infinity) // ESSENCIAL
            
            Spacer(minLength: 10)
        }
        .padding(.horizontal)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Função de Tab de Conteúdo
    func contentTab(title: String, imageName: String) -> some View {
        VStack {
            Text(title)
                .font(.title2.bold())
                .padding(.bottom)

            if UIImage(named: imageName) != nil {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .padding()
                    .cornerRadius(14)
                    .shadow(radius: 5)
            } else {
                Text("⚠️ Imagem não encontrada\n\(imageName)")
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
    }
}


#Preview {
    let exampleSubject = Subject(
        name: "Simple Present",
        color: .blue, sections: <#[ContentSection]#>,
        questions: [
            QuizQuestion(question: "He ___ soccer.", options: ["play", "plays"], correctAnswer: "plays"),
            QuizQuestion(question: "I ___ happy.", options: ["am", "is"], correctAnswer: "am"),
            QuizQuestion(question: "They ___ to school.", options: ["go", "goes"], correctAnswer: "go")
        ]
    )

    NavigationView {
        SubjectDetailView(subject: exampleSubject)
    }
}
