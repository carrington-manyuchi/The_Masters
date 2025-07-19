//
//  ContentView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
// subViews of Order and MenuView

import SwiftUI

struct ContentView: View {
    var orders: [Int] =  [1,3,4,6]
    var showOrders: Bool = true
    var body: some View {
        VStack {
            HeaderView()
                .shadow(radius: 5)
            if showOrders {
                OrderView(orders: orders)
            } else {
                MenuItemView()
                    .padding(5)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 10))
                MenuView()
            }
            Spacer()
        }
        .padding()
        .background(
            .linearGradient(
                colors: [.cyan, Color("Surf"), Color("Sky")],
                startPoint: .topLeading,
                endPoint: .bottom
            )
        )
    }
}

#Preview {
    ContentView()
}





