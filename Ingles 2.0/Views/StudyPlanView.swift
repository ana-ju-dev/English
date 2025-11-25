//
//  StudyPlanView.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct StudyPlanView: View {
    @StateObject var viewModel = StudyPlanViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Título + progresso
            VStack(spacing: 8) {
                Text("Plano de Estudos")
                    .font(.largeTitle.bold())
                
                Text("Progresso: \(viewModel.progressPercentage)%")
                    .font(.headline)
                    .foregroundColor(.blue)
                
                progressBar
            }
            .padding(.top)
            
            // Lista interativa
            List {
                ForEach(viewModel.items) { item in
                    Button {
                        viewModel.toggle(item)
                    } label: {
                        HStack {
                            Text(item.title)
                                .foregroundColor(.primary)

                            Spacer()

                            Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(item.isDone ? .green : .gray)
                                .imageScale(.large)
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
        }
    }
    
    // Barra de progresso igual ao Quiz
    var progressBar: some View {
        let progress = Double(viewModel.progressPercentage) / 100
        
        return ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray.opacity(0.2))
                .frame(height: 12)
            
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.blue.opacity(0.8))
                .frame(width: UIScreen.main.bounds.width * 0.8 * progress, height: 12)
                .animation(.spring(), value: progress)
        }
        .padding(.horizontal)
    }
}

#Preview {
    StudyPlanView()
}
