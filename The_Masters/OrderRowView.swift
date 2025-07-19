//
//  OrderRowView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct OrderRowView: View {
    var order: Int
    var body: some View {
        HStack(alignment: .lastTextBaseline) {
            VStack(alignment: .leading) {
                Text("Your order item  \(order)")
                HStack {
                    Text("1 @")
                    Text(122.00, format: .currency(code: "ZAR"))
                }
            }
            Spacer()
            Text(122.00, format: .currency(code: "ZAR"))
                .fontWeight(.semibold)
        }
        .padding(.vertical, 8)
        .padding(.horizontal)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
        .shadow(radius: 5, x: 8, y: 8)
    }
}

#Preview {
    OrderRowView(order: 1)
}
