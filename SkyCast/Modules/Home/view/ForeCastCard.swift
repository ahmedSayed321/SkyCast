//
//  ForecastCard.swift
//  SkyCast
//

import SwiftUI

// MARK: - Single forecast row
struct ForecastRow: View {
    let forecast: DayForecast

    private var barFraction: (low: CGFloat, high: CGFloat) {
        let range = forecast.absoluteHigh - forecast.absoluteLow
        guard range > 0 else { return (0, 1) }
        return (
            CGFloat((forecast.lowC - forecast.absoluteLow) / range),
            CGFloat((forecast.highC - forecast.absoluteLow) / range)
        )
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(forecast.label)
                .font(.system(size: 17, weight: .medium))
                .foregroundColor(.white)
                .frame(width: 100, alignment: .leading)

            AsyncImage(url: URL(string: "https:\(forecast.conditionIcon)")) { phase in
                if case .success(let image) = phase {
                    image.resizable().scaledToFit().frame(width: 28, height: 28)
                } else {
                    Image(systemName: "sun.max.fill")
                        .foregroundColor(.yellow)
                        .frame(width: 28, height: 28)
                }
            }

            Spacer()

            Text("\(Int(forecast.lowC))°")
                .font(.system(size: 17))
                .foregroundColor(.white.opacity(0.6))
                .frame(width: 36, alignment: .trailing)

            // Temperature range bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.2))
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [.blue, .cyan, .yellow, .orange],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(
                            width: geo.size.width * (barFraction.high - barFraction.low),
                            height: geo.size.height
                        )
                        .offset(x: geo.size.width * barFraction.low)
                }
            }
            .frame(height: 4)
            .frame(maxWidth: 100)

            Text("\(Int(forecast.highC))°")
                .font(.system(size: 17))
                .foregroundColor(.white)
                .frame(width: 36, alignment: .leading)
        }
        .padding(.vertical, 10)
    }
}

// MARK: - Full forecast card
struct ForecastCard<Detail: View>: View {
    let forecasts: [DayForecast]
    let destination: (DayForecast) -> Detail

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .font(.caption)
                Text("3-DAY FORECAST")
                    .font(.system(size: 12, weight: .semibold))
                    .tracking(1)
            }
            .foregroundColor(.white.opacity(0.6))
            .padding(.bottom, 8)

            Divider().background(Color.white.opacity(0.3))

            ForEach(Array(forecasts.enumerated()), id: \.element.id) { index, forecast in
                NavigationLink(destination: destination(forecast)) {
                    ForecastRow(forecast: forecast)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                if index < forecasts.count - 1 {
                    Divider().background(Color.white.opacity(0.2))
                }
            }
        }
        .padding(16)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal, 16)
    }
}

#Preview {
    ZStack {
        LinearGradient(colors: [.blue, .cyan], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        ForecastCard(forecasts: [
            DayForecast(label: "Today",     dateString: "2026-06-03", conditionIcon: "//cdn.weatherapi.com/weather/64x64/day/113.png", lowC: 10, highC: 24, absoluteLow: 9, absoluteHigh: 25, hourly: []),
            DayForecast(label: "Tomorrow",  dateString: "2026-06-04", conditionIcon: "//cdn.weatherapi.com/weather/64x64/day/116.png", lowC: 11, highC: 17, absoluteLow: 9, absoluteHigh: 25, hourly: []),
            DayForecast(label: "Day After Tomorrow", dateString: "2026-06-05", conditionIcon: "//cdn.weatherapi.com/weather/64x64/day/119.png", lowC: 12, highC: 19, absoluteLow: 9, absoluteHigh: 25, hourly: []),
        ]) { _ in
            EmptyView()
        }
    }
}
