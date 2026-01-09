//
//  StatusBarView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/20.
//

import SwiftUI

struct StatusBarView: View {
    @ObservedObject var orders: OrderModel
    @Binding var showOrders: Bool
    
    var body: some View {
        HStack {
            Text("\(orders.orderItems.count) orders")
            Spacer()
            Button {
                showOrders.toggle()
            } label: {
                Image(systemName: showOrders ? "cart" : "menucard")
            }
            Spacer()
            Label{
                Text(orders.orderTotal, format: .currency(code: "ZAR"))
            } icon: {
                Image(systemName: orders.orderItems.isEmpty ? "cart" : "cart.circle.fill")
            }
        }
        .foregroundStyle(.white)
        .font(.title)
    }
    
}

#Preview {
    StatusBarView(orders: OrderModel(), showOrders: .constant(false))
}
