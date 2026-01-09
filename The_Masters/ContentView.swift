//
//  ContentView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
// subViews of Order and MenuView

import SwiftUI

struct ContentView: View {
    var menu: [MenuItem]
    @StateObject var orders: OrderModel =  OrderModel()
    @State private var showOrders: Bool = true
    @State private var addedItem: Bool = false
    @State private var selectedItem: MenuItem = noMenuItem
    var body: some View {
        VStack {
            HeaderView(orders: orders)
                .shadow(radius: 5)
            StatusBarView(orders: orders, showOrders: $showOrders)
            
            if showOrders {
                OrderView(orders: orders)
            } else {
                MenuItemView(item: $selectedItem, orders: orders)
                    .padding()
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 10))
                MenuView(menu: menu, selectedItem: $selectedItem)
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
    ContentView(menu: MenuModel().menu)
}





