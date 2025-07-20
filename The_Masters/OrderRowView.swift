//
//  OrderRowView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct OrderRowView: View {
    @Binding var order: OrderItem
    var body: some View {
        HStack(alignment: .lastTextBaseline) {
            VStack(alignment: .leading) {
                    Text(order.item.name)
                HStack {
                    Text(order.quantity, format: .number)
                    Text(order.item.price, format: .currency(code: "ZAR"))
                }
            }
            HStack {
                Spacer()
                Text(order.extPrice, format: .currency(code: "ZAR"))
                    .fontWeight(.semibold)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(radius: 5, x: 8, y: 8)
    }
}

#Preview {
    OrderRowView(order: .constant(testOrderItem))
}
