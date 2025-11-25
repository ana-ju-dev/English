//
//  conteudoTresView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 15/11/25.
//

import SwiftUI

struct Present: View {
    var body: some View {
        TabView {
            // ABA 1
            VStack {
                Text("Present Perfect Continuous")
                    .font(.title).bold()
                    .foregroundStyle(.green)
                Image("present001")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Geral", systemImage: "clock.arrow.circlepath")
            }

            // ABA 2
            VStack {
                Text("Formação")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.white)
                Image("present01")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Formação", systemImage: "book.fill")
            }

            // ABA 3
            VStack {
                Text("Exemplos")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.white)
                Image("presentEx")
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
                    .foregroundStyle(.orange)
                QuizViewTwo()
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
    Present()
}
