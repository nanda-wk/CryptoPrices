//
//  HomeView.swift
//  CryptoPrices
//
//  Created by Nanda Win Kyu on 2025-09-06.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        List {
            sectionHeader

            myCoinsSection

            trendingCoinsSection
        }
        .listStyle(.plain)
        .background(.bgMain)
    }
}

extension HomeView {
    @ViewBuilder
    private var sectionHeader: some View {
        Section {
            Text("Trade Now and Get\nYour Life")
                .frame(maxWidth: .infinity, alignment: .center)
                .multilineTextAlignment(.center)
                .fontWeight(.semibold)
                .font(.title)
                .padding(.bottom, 40)

            WalletStatisticView()
        }
    }

    @ViewBuilder
    private var myCoinsSection: some View {
        Section {
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 16) {
                    ForEach(0 ..< 5) { _ in
                        MyCoinItem()
                    }
                }
                .padding(.horizontal)
            }
        } header: {
            HomeHeader(
                title: "My Coins 😎",
                actionTitle: "See All"
            ) {}
        }
    }

    private func MyCoinItem() -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                AsyncImage(url: nil) { img in
                    img
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                        .progressViewStyle(.circular)
                        .scaleEffect(1.2)
                }
                .frame(width: 40, height: 40)

                VStack(alignment: .leading, spacing: 4) {
                    Text("BTC")
                        .fontWeight(.semibold)
                    Text("Bitcoin")
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
            }

            HStack {
                Text("$24,209")
                    .fontWeight(.semibold)
                Spacer()
                Label("6,21%", systemImage: "chevron.down")
                    .foregroundStyle(.red)
            }
        }
        .frame(width: 240)
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.white)
        )
    }

    @ViewBuilder
    private var trendingCoinsSection: some View {
        Section {
            LazyVStack(spacing: 16) {
                ForEach(0 ..< 15) { _ in
                    TrendingCoinItem()
                }
            }
        } header: {
            HomeHeader(
                title: "Trending 🔥",
                actionTitle: "See All"
            ) {}
        }
    }

    private func TrendingCoinItem() -> some View {
        HStack(spacing: 6) {
            AsyncImage(url: nil) { img in
                img
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
                    .progressViewStyle(.circular)
                    .scaleEffect(1.2)
            }
            .frame(width: 40, height: 40)

            VStack(alignment: .leading, spacing: 4) {
                Text("BTC")
                    .fontWeight(.semibold)
                Text("Bitcoin")
                    .font(.subheadline)
                    .fontWeight(.medium)
            }

            Spacer()

            Label("6,21%", systemImage: "chevron.up")
                .foregroundStyle(.appGreen)
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.white)
        )
        .padding(.horizontal)
    }
}

#Preview {
    HomeView()
}
