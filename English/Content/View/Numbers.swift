//
//  conteudoDoisView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 15/11/25.
//

import SwiftUI

struct Numbers: View {
    var body: some View {
        TabView {
            // ABA 1
            VStack {
                Text("Numbers")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.red)
                Image("Numbers")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Geral", systemImage: "clock.arrow.circlepath")
            }

            // ABA 2
            VStack {
                Text("Cardinal Numbers")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.orange)
                Image("Cardinal")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Cardinal", systemImage: "book.fill")
            }

            // ABA 3
            VStack {
                Text("Ordinal Numbers")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.red)
                Image("Ordinal")
                    .resizable()
            }
            .padding()
            .tabItem {
                Label("Ordinal", systemImage: "text.quote")
            }

            // ABA 4
            VStack {
                Text("Quiz")
                    .font(.largeTitle).bold()
                    .foregroundStyle(.orange)
                QuizViewThree()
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
    Numbers()
}
