//
//  StudyPlanViewModel.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 23/11/25.
//

import SwiftUI

class StudyPlanViewModel: ObservableObject {
    @Published var items: [StudyItem] = [] {
        didSet {
            saveProgress()
        }
    }
    
    init() {
        // ❗ IMPORTANTE:
        // Isso apaga os itens antigos salvos e força o app a usar os novos nomes
        UserDefaults.standard.removeObject(forKey: "studyPlan")
        
        loadProgress()
    }
    
    func loadProgress() {
        if let data = UserDefaults.standard.data(forKey: "studyPlan"),
           let decoded = try? JSONDecoder().decode([StudyItem].self, from: data) {
            self.items = decoded
        } else {
            // 🟪 Aqui você pode alterar os nomes DO JEITO QUE QUISER
            self.items = [
                StudyItem(title: "Modal Verbs", isCompleted: false),
                StudyItem(title: "Numbers", isCompleted: false),
                StudyItem(title: "Present Perfect Continuous", isCompleted: false),
                StudyItem(title: "Exercises Quiz", isCompleted: false)
            ]
        }
    }
    
    func saveProgress() {
        if let encoded = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encoded, forKey: "studyPlan")
        }
    }
    
    var progress: Double {
        guard !items.isEmpty else { return 0 }
        let completed = items.filter { $0.isCompleted }.count
        return Double(completed) / Double(items.count)
    }
}
