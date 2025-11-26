//
//  conteudoQuatroView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 15/11/25.
//

import SwiftUI

struct ModalVerbs: View {
    var body: some View {
        TabView {
            // ABA 1
            VStack {
                Text("Modal Verbs")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.yellow)
                Image("ModalVerbs")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Geral", systemImage: "clock.arrow.circlepath")
            }

            // ABA 2
            VStack {
                Text("Principais Modais")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.yellow)
                Image("PrincipaisModais")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Explicação", systemImage: "book.fill")
            }

            // ABA 3
            VStack {
                Text("Exemplos")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.yellow)
                Image("exemplosModais")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Exemplos", systemImage: "text.quote")
            }

            // ABA 4
            VStack {
                Text("Quiz")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.yellow)
                QuizViewOne()
                .tabItem {
                    
                }
            }
            .padding()
            .tabItem {
                Label("Quiz", systemImage: "questionmark.circle")
            }
        }
    }
}

#Preview {
    ModalVerbs()
}
//QuizView()
//.tabItem {
//    Label("Quiz", systemImage: "questionmark.circle")
//}

