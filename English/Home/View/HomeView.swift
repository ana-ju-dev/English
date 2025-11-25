//
//  HomeView.swift
//  English
//
//  Created by Ana Julia da Cunha Pereira on 09/09/25.

//import SwiftUI
//
//struct HomeView: View {
//    @ObservedObject var viewModel: HomeViewModel
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 20) {
//                
//                NavigationLink(destination: HomeViewRouter.makeSimplePresentView()) {
//                    Text("Simple Present")
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue.opacity(0.8))
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//                
//                NavigationLink(destination: HomeViewRouter.makePresentContinuousView()) {
//                    Text("Present Continuous")
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.green.opacity(0.8))
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//                
//                NavigationLink(destination: HomeViewRouter.makeSimplePastView()) {
//                    Text("Simple Past")
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.orange.opacity(0.8))
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//                
//                NavigationLink(destination: HomeViewRouter.makePastContinuousView()) {
//                    Text("Past Continuous")
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.purple.opacity(0.8))
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                }
//
//                Spacer()
//                
//                Text("@Created by Ana Julia e Rikelv")
//                                    .font(.footnote.bold())
//                                   .foregroundColor(.gray)
//                                   .padding(.bottom, 50)
//            }
//            .padding()
//            .navigationTitle("Conteúdos de Inglês")
//            
//        }
//    }
//}

import SwiftUI

struct HomeView: View {
    
    let items: [HomeItem] = [
        HomeItem(title: "Modal Verbs", icon: "book.fill", color: .orange, destination: AnyView(ModalVerbs())),
        HomeItem(title: "Numbers", icon: "book.fill", color: .blue, destination: AnyView(Numbers())),
        HomeItem(title: "Present Perfect Continuous", icon: "book.fill", color: .yellow, destination: AnyView(Present())),
//        HomeItem(title: "Exercícios", icon: "book.fill", color: .orange, destination: AnyView(SimplePresentView())),
        HomeItem(
            title: "Study Plan",
            icon: "list.bullet.clipboard",
            color: .pink,
            destination: AnyView(StudyPlanView())
        ),
        HomeItem(
            title: "Memory Game",
            icon: "brain.head.profile",   // ícone mais legal
            color: .green,
            destination: AnyView(MemoryGameView())
        ),
        HomeItem(
            title: "Sentence Builder",
            icon: "text.badge.plus",
            color: .purple,
            destination: AnyView(SentenceBuilderView())
        )


        

    ]
    
    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(items) { item in
                        NavigationLink(destination: item.destination) {
                            VStack(spacing: 12) {
                                Image(systemName: item.icon)
                                    .font(.system(size: 40))
                                    .foregroundColor(.white)
                                
                                Text(item.title)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity, minHeight: 140)
                            .background(item.color)
                            .cornerRadius(20)
                            .shadow(radius: 4)
                        }
                        
                    }
                    
                }
                .padding()
            }
            .navigationTitle("English 2.0")
        }
        
    }
    
}

struct HomeItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
    let destination: AnyView
}


#Preview {
    HomeView()
}
