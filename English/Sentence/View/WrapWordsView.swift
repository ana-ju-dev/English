//
//  WrapWordsView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//

import SwiftUI

struct WrapWordsView: View {
    let words: [String]
    let onTap: (String) -> Void
    
    var body: some View {
        FlexibleView(
            data: words,
            spacing: 10,
            alignment: .leading
        ) { word in
            Text(word)
                .padding(10)
                .background(Color.blue.opacity(0.3))
                .cornerRadius(8)
                .onTapGesture {
                    onTap(word)
                }
        }
    }
}
