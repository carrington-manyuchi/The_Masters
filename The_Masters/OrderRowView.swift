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
        HStack(alignment: .firstTextBaseline) {
            Text("Your order item  \(order)")
            Spacer()
            Text(122.00, format: .currency(code: "ZAR"))
        }
    }
}

#Preview {
    OrderRowView(order: 1)
}
