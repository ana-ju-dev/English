//
//  HomeViewModel.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var subjects: [Subject] = [
        
        Subject(
            name: "Modal Verbs",
            color: .orange, sections: ContentSection,
            questions: [
                QuizQuestion(
                    question: "Qual é o passado de *go*?",
                    options: ["goed", "went", "goes", "go"],
                    correctAnswer: "went"
                ),
                QuizQuestion(
                    question: "O plural de *child* é:",
                    options: ["childs", "childes", "children", "childrens"],
                    correctAnswer: "children"
                ),
                QuizQuestion(
                    question: "Qual sentença está correta?",
                    options: [
                        "He don't like pizza",
                        "He doesn't likes pizza",
                        "He doesn't like pizza",
                        "He not like pizza"
                    ],
                    correctAnswer: "He doesn't like pizza"
                )
            ]
        ),
        
        Subject(
            name: "Numbers",
            color: .green, sections: <#[ContentSection]#>,
            questions: [
                QuizQuestion(
                    question: "Como se diz *garfo* em inglês?",
                    options: ["spoon", "fork", "plate", "knife"],
                    correctAnswer: "fork"
                ),
                QuizQuestion(
                    question: "A tradução de *tall* é:",
                    options: ["baixo", "alto", "rápido", "fraco"],
                    correctAnswer: "alto"
                ),
                QuizQuestion(
                    question: "*Dog* significa:",
                    options: ["gato", "macaco", "cachorro", "pássaro"],
                    correctAnswer: "cachorro"
                )
            ]
        ),
        
        Subject(
            name: "Present Perfect Continuous",
            color: .purple, sections: <#[ContentSection]#>,
            questions: [
                QuizQuestion(
                    question: "Qual é o foco principal de uma leitura *skimming*?",
                    options: ["Obter detalhes", "Capturar ideias gerais", "Traduzir tudo", "Fazer resumo"],
                    correctAnswer: "Capturar ideias gerais"
                ),
                QuizQuestion(
                    question: "O que é *main idea*?",
                    options: ["Exemplo", "Detalhe", "Mensagem principal", "Título"],
                    correctAnswer: "Mensagem principal"
                ),
                QuizQuestion(
                    question: "*Context clues* servem para:",
                    options: ["Descobrir o significado das palavras", "Ler mais rápido", "Traduzir frases", "Encontrar o verbo"],
                    correctAnswer: "Descobrir o significado das palavras"
                )
            ]
        ),
        
        Subject(
            name: "Listening",
            color: .orange, sections: <#[ContentSection]#>,
            questions: [
                QuizQuestion(
                    question: "Qual técnica ajuda a entender palavras-chave?",
                    options: ["Shadowing", "Scanning", "Pronunciation", "Grammar focus"],
                    correctAnswer: "Shadowing"
                ),
                QuizQuestion(
                    question: "O que você deve tentar identificar primeiro?",
                    options: ["Detalhes minuciosos", "Ideia principal", "Tradução literal", "Verbo no passado"],
                    correctAnswer: "Ideia principal"
                ),
                QuizQuestion(
                    question: "Ouvir mais devagar ajuda com:",
                    options: ["Speed listening", "Vocabulary recognition", "Skimming", "Reading"],
                    correctAnswer: "Vocabulary recognition"
                )
            ]
        )
    ]
}

