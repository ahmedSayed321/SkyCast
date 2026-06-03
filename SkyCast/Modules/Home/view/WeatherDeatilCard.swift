//
//  WeatherDetailCard.swift
//  SkyCast
//

import SwiftUI

struct WeatherDetailCard: View {
    let icon: String
    let title: String
    let value: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Title row
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                Text(title.uppercased())
                    .font(.system(size: 12, weight: .semibold))
                    .tracking(1)
            }
            .foregroundColor(.white.opacity(0.6))

            Spacer()

            // Main value
            Text(value)
                .font(.system(size: 28, weight: .medium))
                .foregroundColor(.white)

            // Subtitle
            Text(subtitle)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.7))
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .frame(height: 130)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ZStack {
        LinearGradient(colors: [.blue, .teal], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        HStack(spacing: 12) {
            WeatherDetailCard(icon: "eye", title: "Visibility", value: "10 km", subtitle: "Perfectly clear")
            WeatherDetailCard(icon: "humidity", title: "Humidity", value: "86%", subtitle: "High — the air feels moist")
        }
        .padding()
    }
}
