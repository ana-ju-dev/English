//
//  SentenceBuilder.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//
import SwiftUI

struct SentenceBuilderView: View {
    
    @StateObject private var viewModel = SentenceBuilderViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Sentence Builder")
                .font(.largeTitle.bold())
            
            // 🟦 FRASE MONTADA
            VStack {
                if viewModel.selectedWords.isEmpty {
                    Text("Monte a frase…")
                        .foregroundColor(.gray)
                        .font(.title3)
                        .padding(.vertical, 12)
                        .frame(maxWidth: .infinity)
                } else {
                    Text(viewModel.selectedWords.joined(separator: " "))
                        .font(.title2)
                        .padding()
                        .frame(maxWidth: .infinity)
                }
            }
            .background(Color.gray.opacity(0.15))
            .cornerRadius(12)
            .padding(.horizontal)
            
            // 🟩 FEEDBACK COM ALTURA FIXA
            Text(viewModel.resultMessage)
                .font(.title3.bold())
                .foregroundColor(viewModel.resultMessage.contains("✔️") ? .green : .red)
                .frame(height: 28)
                .opacity(viewModel.resultMessage.isEmpty ? 0 : 1)
            
            
            // 🟨 ÁREA DAS PALAVRAS — SEM SCROLL, CENTRALIZADA
            ZStack {
                VStack {
                    Spacer()
                    
                    WrapWordsView(words: viewModel.shuffledWords) { word in
                        viewModel.selectWord(word)
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
            .frame(height: 260)
            .background(Color.blue.opacity(0.08))
            .cornerRadius(12)
            .padding(.horizontal)
            
            
            Button("Próxima Frase") {
                withAnimation {
                    viewModel.loadNewSentence()
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue.opacity(0.2))
            .cornerRadius(12)
            .padding(.horizontal)
            
            Spacer()
        }
        .padding(.top)
    }
}
