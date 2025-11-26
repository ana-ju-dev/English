//
//  MemoryGameViewModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//
import SwiftUI

class MemoryGameViewModel: ObservableObject {
    
    @Published var cards: [MemoryCard] = []
    @Published var score: Int = 0
    
    private var selectedIndex: Int? = nil
    
    // Pares corrigidos (sem colisões)
    let contentPairs = [
        // Modal verbs
        ("Can", "Habilidade"),
//        ("May", "Permissão formal"),
        ("Might", "Possibilidade"),
//        ("Should", "Conselho"),
//        ("Mustn't", "Proibição"),
//        ("Have to", "Obrigação"),
        
        // Cardinais (Uso apenas palavras ↔ português)
        ("One", "Um"),
        ("Five", "Cinco"),
        ("Twelve", "Doze"),
//        ("Fifteen", "Quinze"),
//        ("Twenty", "Vinte"),
        
        // Ordinais (Uso apenas palavras ↔ português)
        ("First", "Primeiro"),
        ("Second", "Segundo"),
//        ("Third", "Terceiro"),
//        ("Fifth", "Quinto"),
//        ("Twentieth", "Vigésimo")
    ]
    
    init() {
        startGame()
    }
    
    // MARK: - Iniciar jogo
    
    func startGame() {
        score = 0
        selectedIndex = nil
        
        var temp: [MemoryCard] = []
        
        for (front, back) in contentPairs {
            // Criamos o par real
            temp.append(MemoryCard(front: front, back: back))
            temp.append(MemoryCard(front: back, back: front))
        }
        
        cards = temp.shuffled()
    }
    
    // MARK: - Quando clica na carta
    
    func handleTap(_ index: Int) {
        guard !cards[index].isFlipped,
              !cards[index].isMatched
        else { return }
        
        cards[index].isFlipped = true
        
        if let first = selectedIndex {
            checkMatch(firstIndex: first, secondIndex: index)
            selectedIndex = nil
        } else {
            selectedIndex = index
        }
    }
    
    // MARK: - Verificação de match
    
    private func checkMatch(firstIndex: Int, secondIndex: Int) {
        
        if cards[firstIndex].back == cards[secondIndex].front {
            // Match!
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                self.cards[firstIndex].isMatched = true
                self.cards[secondIndex].isMatched = true
                self.score += 1
            }
        } else {
            // Errou → vira as duas de volta
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                self.cards[firstIndex].isFlipped = false
                self.cards[secondIndex].isFlipped = false
            }
        }
    }
}
