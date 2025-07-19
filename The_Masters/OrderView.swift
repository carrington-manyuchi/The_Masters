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
        ZStack(alignment: .top) {
                        
            ScrollView {
                ForEach(orders, id: \.self) { order in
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
                    Text(129.99, format: .currency(code: "ZAR"))
                } icon: {
                    Image(systemName: orders.isEmpty ? "cart" : "cart.circle.fill")
                }
            }
            .padding()
            .background(.ultraThinMaterial)
        }
        .background(Color("Surf"))
    }
}

#Preview {
    OrderView(orders:  [1,3,4,6])
        
}
