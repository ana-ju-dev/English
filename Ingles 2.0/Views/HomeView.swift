import SwiftUI

struct HomeView: View {

    // Lista de matérias da tela inicial
    let subjects: [Subject] = [
        Subject(
            name: "Simple Present",
            color: .blue,
            sections: [
                ContentSection(
                    title: "Aula 1",
                    topics: [
                        ContentTopic(title: "Uso do Simple Present", imageName: "conteudo1_1"),
                        ContentTopic(title: "Regras do Verbo", imageName: "conteudo2_1"),
                        ContentTopic(title: "Exemplos Práticos", imageName: "conteudo3_1")
                    ]
                ),
                ContentSection(
                    title: "Aula 2",
                    topics: [
                        ContentTopic(title: "Afirmações", imageName: "conteudo4_1"),
                        ContentTopic(title: "Negativas", imageName: "conteudo5_1"),
                        ContentTopic(title: "Interrogativas", imageName: "conteudo6_1")
                    ]
                )
            ],
            questions: [
                QuizQuestion(question: "He ___ soccer.", options: ["play", "plays"], correctAnswer: "plays"),
                QuizQuestion(question: "I ___ happy.", options: ["am", "is"], correctAnswer: "am"),
                QuizQuestion(question: "They ___ to school.", options: ["go", "goes"], correctAnswer: "go")
            ]
        ),
        
        
        Subject(
            name: "Past Simple",
            color: .red,
            sections: [
                ContentSection(
                    title: "Aula 1",
                    topics: [
                        ContentTopic(title: "Uso do Past Simple", imageName: "conteudo1_2"),
                        ContentTopic(title: "Verb Tenses", imageName: "conteudo2_2")
                    ]
                )
            ],
            questions: [
                QuizQuestion(question: "They ___ yesterday.", options: ["go", "went"], correctAnswer: "went")
            ]
        )
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    Text("Estudos de Inglês")
                        .font(.largeTitle.bold())
                        .padding(.leading)

                    ForEach(subjects) { subject in
                        NavigationLink {
                            SubjectDetailView(subject: subject)
                        } label: {
                            subjectCard(subject)
                        }
                        .buttonStyle(.plain)
                    }

                    Spacer()
                }
                .padding(.top)
            }
        }
    }

    // MARK: - Cartão de matéria
    func subjectCard(_ subject: Subject) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(subject.color.opacity(0.15))

            VStack(alignment: .leading, spacing: 12) {
                Text(subject.name)
                    .font(.title2.bold())
                    .foregroundColor(subject.color)

                Text("\(subject.sections.count) partes • \(subject.questions.count) perguntas")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .frame(height: 120)
        .padding(.horizontal)
    }
}

#Preview {
    HomeView()
}
