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
            if showOrders {
                OrderView(orders: orders)
                    .background(.red)
            } else {
                MenuItemView()
                MenuView()
            }
                
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}





