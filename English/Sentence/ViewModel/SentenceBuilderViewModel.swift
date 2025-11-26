//
//  SentenceBuilderViewModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//

import SwiftUI

class SentenceBuilderViewModel: ObservableObject {
    
    // Frases baseadas no seu conteúdo (PDF)
    // Você pode adicionar mais quando quiser!
    private let sentences: [SentenceModel] = [
        
        SentenceModel(
            correctSentence: "You have been studying a lot",
            words: ["You", "have", "been", "studying", "a", "lot"]
        ),
        
        SentenceModel(
            correctSentence: "Jéssica has been reading a book",
            words: ["Jéssica", "has", "been", "reading", "a", "book"]
        ),
        
        SentenceModel(
            correctSentence: "I can swim",
            words: ["I", "can", "swim"]
        ),
        
        SentenceModel(
            correctSentence: "You should go now",
            words: ["You", "should", "go", "now"]
        ),
        
        SentenceModel(
            correctSentence: "You might be sick",
            words: ["You", "might", "be", "sick"]
        ),
        
        SentenceModel(
            correctSentence: "They have been waiting for hours",
            words: ["They", "have", "been", "waiting", "for", "hours"]
        )
    ]
    
    @Published var currentSentence: SentenceModel?
    @Published var shuffledWords: [String] = []
    @Published var selectedWords: [String] = []
    @Published var resultMessage: String = ""
    
    init() {
        loadNewSentence()
    }
    
    func loadNewSentence() {
        resultMessage = ""
        selectedWords = []
        
        if let randomSentence = sentences.randomElement() {
            currentSentence = randomSentence
            shuffledWords = randomSentence.words.shuffled()
        }
    }
    
    func selectWord(_ word: String) {
        selectedWords.append(word)
        
        // Quando acertar tudo
        if selectedWords.count == currentSentence?.words.count {
            checkSentence()
        }
    }
    
    func checkSentence() {
        let userSentence = selectedWords.joined(separator: " ")
        
        if userSentence == currentSentence?.correctSentence {
            resultMessage = "✔️ Correto!"
        } else {
            resultMessage = "❌ Tente novamente!"
            selectedWords.removeAll()
        }
    }
}
