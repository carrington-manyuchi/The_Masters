//
//  OrderView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct OrderView: View {
    var orders: [Int]

    var body: some View {
        VStack {
            Label{
                Text(129.99, format: .currency(code: "ZAR"))
            } icon: {
                Image(systemName: orders.isEmpty ? "cart" : "cart.circle.fill")
            }
            HStack {
                Text("Order Pizza")
                    .font(.title)
            }
            ScrollView {
                ForEach(orders, id: \.self) { order in
                    OrderRowView(order: order)
                        .padding(.bottom, 6)
                        .padding(.horizontal, 7)
                }
            }
        }
    }
}

#Preview {
    OrderView(orders:  [1,3,4,6])
}
