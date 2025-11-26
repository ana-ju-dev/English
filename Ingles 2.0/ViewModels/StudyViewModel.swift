//
//  StudyViewModel.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//
import Foundation
import SwiftUI

class StudyPlanViewModel: ObservableObject {
    @Published var items: [StudyPlanItem] = [] {
        didSet { saveProgress() }
    }
    
    // Aqui usamos apenas os nomes das matérias,
    // sem criar Subjects completos (isso causava erro).
    let subjectNames = [
        "Gramática",
        "Vocabulário",
        "Reading",
        "Listening"
    ]
    
    init() {
        loadProgress()
        
        if items.isEmpty {
            generatePlan()
        }
    }
    
    func generatePlan() {
        var newItems: [StudyPlanItem] = []
        
        for name in subjectNames {
            newItems.append(StudyPlanItem(title: "\(name) - Parte 1"))
            newItems.append(StudyPlanItem(title: "\(name) - Parte 2"))
            newItems.append(StudyPlanItem(title: "\(name) - Parte 3"))
            newItems.append(StudyPlanItem(title: "\(name) - Quiz"))
        }
        
        items = newItems
    }
    
    func toggle(_ item: StudyPlanItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isDone.toggle()
        }
    }
    
    func saveProgress() {
        if let encoded = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encoded, forKey: "studyPlan")
        }
    }
    
    func loadProgress() {
        if let data = UserDefaults.standard.data(forKey: "studyPlan"),
           let decoded = try? JSONDecoder().decode([StudyPlanItem].self, from: data) {
            items = decoded
        }
    }
    
    var progressPercentage: Int {
        guard items.count > 0 else { return 0 }
        let done = items.filter { $0.isDone }.count
        return Int((Double(done) / Double(items.count)) * 100)
    }
}
