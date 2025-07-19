//
//  MenuItemView.swift
//  The_Masters
//
//  Created by Manyuchi, Carrington C on 2025/07/19.
//

import SwiftUI

struct MenuItemView: View {
    var body: some View {
        VStack {
            HStack {
                Text("Margherrita Huli Pizza")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.ultraThickMaterial)
                    .padding(.leading)
                
                if let image = UIImage(named: "0x_lg") {
                    Image(uiImage: image )
                        .resizable()
                        .scaledToFit()
                        .padding(.vertical, 5)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                } else {
                    Image("surfboard_lg")
                        .resizable()
                        .scaledToFit()
                        .rotationEffect(.degrees(180))
                }
            }
            .background(
                .linearGradient(
                    colors: [Color("Surf"), Color("Sky").opacity(0.1)],
                    startPoint: .leading,
                    endPoint: .trailing
                ), in: Capsule()
            )
            .shadow(color: .teal, radius: 5, x: 8, y: 8)

            VStack(alignment: .leading) {
                ScrollView {
                    Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Morbi ut erat quis quam egestas tempor in eu leo. Sed aliquam, ipsum ut auctor maximus, lacus tellus volutpat eros, nec dapibus ante tellus eget justo. Nam faucibus porttitor libero, a dignissim purus consectetur sit amet. Interdum et malesuada fames ac ante.")
                        .font(.custom("Georgia", size: 18, relativeTo: .body))
                }
            }
        }
        
    }
}

#Preview {
    VStack {
        MenuItemView()
    }
    .padding()
}
