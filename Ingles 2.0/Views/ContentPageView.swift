//
//  Untitled.swift
//  Ingles 2.0
//
//  Created by Ana Julia da Cunha Pereira on 22/11/25.
//

import SwiftUI

struct ContentPageView: View {
    let imageName: String

    var body: some View {
        ScrollView {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .padding()
        }
    }
}

#Preview {
    ContentPageView(imageName: "conteudo1")
}
