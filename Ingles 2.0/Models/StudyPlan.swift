//
//  StudyPlanItem.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct StudyPlanItem: Identifiable, Codable {
    let id = UUID()
    let title: String
    var isDone: Bool = false
}
