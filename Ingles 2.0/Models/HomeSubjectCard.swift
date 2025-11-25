//
//  HomeSubjectCard.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct HomeSubjectCard: View {
    let subject: Subject   // recebe o modelo Subject

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {

                Text(subject.name)
                    .font(.title3.bold())
                    .foregroundColor(.white)

                Text("Acessar conteúdos")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.9))
                .font(.headline)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(subject.color)
        )
        .shadow(color: subject.color.opacity(0.25), radius: 8, x: 0, y: 4)
        .padding(.horizontal)
    }
}

