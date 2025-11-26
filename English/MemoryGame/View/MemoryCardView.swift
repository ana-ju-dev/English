//
//  MemoryCardView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//

import SwiftUI

struct MemoryCardView: View {
    let card: MemoryCard
    
    var body: some View {
        ZStack {
            if card.isFlipped || card.isMatched {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white)
                    .shadow(radius: 3)
                
                Text(card.front)
                    .font(.headline)
                    .foregroundColor(.blue)
                    .padding()
            } else {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.blue.opacity(0.2))
                
                Image(systemName: "questionmark")
                    .font(.largeTitle)
                    .foregroundColor(.blue)
            }
        }
        .frame(height: 110)
        .animation(.easeInOut, value: card.isFlipped)
    }
}
