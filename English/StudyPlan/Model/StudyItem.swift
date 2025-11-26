//
//  StudyItem.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//
import SwiftUI
import Foundation

struct StudyItem: Identifiable, Codable {
    let id = UUID()
    let title: String
    var isCompleted: Bool
}
