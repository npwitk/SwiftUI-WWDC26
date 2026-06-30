//
//  SwipeActions.swift
//  SwiftUI-WWDC26
//
//  Created by Nonprawich I. on 30/6/26.
//

import SwiftUI

struct Card: Identifiable {
    var color: Color
    
    var id: String {
        String(describing: color)
    }
}

struct SwipeActions: View {
    @State private var cards: [Card] = [
        .init(color: .purple),
        .init(color: .blue),
        .init(color: .green),
        .init(color: .yellow),
        .init(color: .gray)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 15) {
                ForEach(cards) { card in
                    RoundedRectangle(cornerRadius: 30)
                        .fill(card.color.gradient)
                        .frame(height: 90)
                        .swipeActions {
                            Button(role: .destructive) {
                                
                            }
                        }
                        .swipeActions(edge: .leading) {
                            Button {
                                
                            } label: {
                                Text("iajs;ldgj")
                            }
                        }
                }
            }
        }
        .swipeActionsContainer()
        .safeAreaPadding(15)
    }
}

#Preview {
    SwipeActions()
}
