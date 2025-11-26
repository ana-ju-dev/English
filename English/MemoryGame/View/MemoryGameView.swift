//
//  MemoryGameView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//
import SwiftUI

struct MemoryGameView: View {
    
    @StateObject private var viewModel = MemoryGameViewModel()
    
    let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Jogo da Memória")
                .font(.largeTitle.bold())
            
            Text("Pontuação: \(viewModel.score)")
                .font(.title2)
                .foregroundColor(.purple)
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(viewModel.cards.indices, id: \.self) { index in
                        MemoryCardView(card: viewModel.cards[index])
                            .onTapGesture {
                                viewModel.handleTap(index)
                            }
                    }
                }
                .padding()
            }
            
            Button("Reiniciar") {
                viewModel.startGame()
            }
            .padding()
            .background(.blue.opacity(0.25))
            .cornerRadius(12)
            
        }
        .padding()
    }
}
