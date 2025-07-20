//
//  OrderView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct OrderView: View {
    @ObservedObject var orders: OrderModel
    
    var body: some View {
        VStack {
            ZStack(alignment: .top) {
                
                ScrollView {
                    ForEach($orders.orderItems) { order in
                        OrderRowView(order: order)
                            .padding(.bottom, 6)
                            .padding(.horizontal, 7)
                    }
                }
                .padding(.top, 69)
                
                HStack {
                    Text("Order Pizza")
                        .font(.title)
                    Spacer()
                    Label{
                        Text(orders.orderTotal, format: .currency(code: "ZAR"))
                    } icon: {
                        Image(systemName: orders.orderItems.isEmpty ? "cart" : "cart.circle.fill")
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
            }
            .padding()
            
            Button("Delete Order") {
                if !orders.orderItems.isEmpty {orders.removeLast() }
            }
            .padding(.horizontal, 20)
            .padding( 5)
            .background(.regularMaterial, in: Capsule())
            .padding()
        }
        .background(Color("Surf"))
    }
}

#Preview {
    OrderView(orders: OrderModel())
    
}
