//
//  FlexibleView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 24/11/25.
//
import SwiftUI

struct FlexibleView<Data: Collection, Content: View>: View where Data.Element: Hashable {
    
    let data: Data
    let spacing: CGFloat
    let alignment: HorizontalAlignment
    let content: (Data.Element) -> Content
    
    @State private var totalHeight = CGFloat.zero
    
    var body: some View {
        GeometryReader { geometry in
            self.generateContent(in: geometry)
        }
        .frame(height: totalHeight)
    }
    
    private func generateContent(in g: GeometryProxy) -> some View {
        var width = CGFloat.zero
        var height = CGFloat.zero
        
        return ZStack(alignment: .topLeading) {
            
            // 👇 ALTERAÇÃO IMPORTANTE:
            // Agora tratamos data como um Array para evitar erro de conformidade
            ForEach(Array(data), id: \.self) { item in
                content(item)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 4)
                    .alignmentGuide(.leading) { dimension in
                        
                        if width + 100 > g.size.width {
                            width = 0
                            height += 40
                        }
                        
                        let result = width
                        width += 100
                        return result
                    }
                    .alignmentGuide(.top) { _ in
                        let result = height
                        return result
                    }
            }
        }
        .background(heightReader($totalHeight))
    }
    
    private func heightReader(_ binding: Binding<CGFloat>) -> some View {
        GeometryReader { geometry -> Color in
            DispatchQueue.main.async {
                binding.wrappedValue = geometry.size.height
            }
            return .clear
        }
    }
}
