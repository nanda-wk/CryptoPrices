//
//  WalletStatisticView.swift
//  CryptoPrices
//
//  Created by Nanda Win Kyu on 2025-09-06.
//

import SwiftUI

struct WalletStatisticView: View {
    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 40) {
                VStack(alignment: .leading) {
                    Text("Total Coins")
                        .fontWeight(.medium)
                        .foregroundStyle(.appGray)

                    Text("$7,273,291")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                }

                HStack {
                    VStack(alignment: .leading) {
                        Text("Today's Profit")
                            .fontWeight(.medium)
                            .foregroundStyle(.appGray)

                        Text("$193,28")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                    }

                    Spacer()

                    Label("2,41%", systemImage: "chevron.up")
                        .fontWeight(.medium)
                        .foregroundStyle(.appGreen)
                        .padding(.horizontal)
                        .padding(.vertical, 10)
                        .background(
                            Capsule()
                                .fill(Color(hex: "D6F5F3"))
                        )
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "028090"), Color(hex: "00BFB2")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            )
            .padding(.bottom, 40)
            .padding(.horizontal)
        }
    }
}
