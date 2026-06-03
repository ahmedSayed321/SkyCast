//
//  HeaderView.swift
//  SkyCast
//

import SwiftUI

struct HeaderView: View {
    let locationName: String
    let tempC: Double
    let feelsLikeC: Double
    let conditionText: String
    let conditionIcon: String
    let highC: Double
    let lowC: Double

    var body: some View {
        VStack(spacing: 4) {
            // City Name
            Text(locationName)
                .font(.system(size: 34, weight: .regular))
                .foregroundColor(.white)

            // Temperature
            Text("\(Int(tempC))°")
                .font(.system(size: 96, weight: .thin))
                .foregroundColor(.white)

            // Condition with icon
            HStack(spacing: 6) {
                AsyncImage(url: URL(string: "https:\(conditionIcon)")) { phase in
                    if case .success(let image) = phase {
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                    } else {
                        Image(systemName: "cloud.fill")
                            .foregroundColor(.white)
                    }
                }
                Text(conditionText)
                    .font(.system(size: 20, weight: .regular))
                    .foregroundColor(.white)
            }

            // High / Low
            HStack(spacing: 16) {
                Label("H: \(Int(highC))°", systemImage: "arrow.up")
                Label("L: \(Int(lowC))°", systemImage: "arrow.down")
            }
            .font(.system(size: 17, weight: .medium))
            .foregroundColor(.white.opacity(0.85))
        }
        .padding(.top, 60)
        .padding(.bottom, 20)
    }
}

#Preview {
    ZStack {
        Color.blue.ignoresSafeArea()
        HeaderView(
            locationName: "San Francisco",
            tempC: 10,
            feelsLikeC: 9,
            conditionText: "Clear",
            conditionIcon: "//cdn.weatherapi.com/weather/64x64/night/113.png",
            highC: 24,
            lowC: 10
        )
    }
}
