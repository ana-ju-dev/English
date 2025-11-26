//
//  StudyPlanView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct StudyPlanView: View {
    @StateObject private var viewModel = StudyPlanViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            Text("Plano de Estudos")
                .font(.largeTitle.bold())
            
            // BARRA DE PROGRESSO
            VStack(alignment: .leading) {
                Text("Progresso: \(Int(viewModel.progress * 100))%")
                    .font(.headline)
                
                ProgressView(value: viewModel.progress)
                    .tint(.purple)
                    .scaleEffect(x: 1, y: 2, anchor: .center)
            }
            .padding(.vertical)
            
            // LISTA DOS ITENS
            List {
                ForEach($viewModel.items) { $item in
                    HStack {
                        Text(item.title)
                        Spacer()
                        Toggle("", isOn: $item.isCompleted)
                            .labelsHidden()
                    }
                }
            }
            
        }
        .padding()
    }
}

#Preview {
    StudyPlanView()
}
