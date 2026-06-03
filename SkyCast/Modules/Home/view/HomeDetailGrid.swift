//
//  WeatherDetailGrid.swift
//  SkyCast
//

import SwiftUI

struct WeatherDetailGrid: View {
    let visibilityKm: Double
    let humidity: Int
    let feelsLikeC: Double
    let pressureMb: Double

    // Helpers for human-readable subtitles
    private var visibilitySubtitle: String {
        switch visibilityKm {
        case ..<1:   return "Very poor visibility"
        case ..<5:   return "Below average"
        case ..<10:  return "Average visibility"
        default:     return "Perfectly clear"
        }
    }

    private var humiditySubtitle: String {
        switch humidity {
        case ..<30:  return "Low — air feels dry"
        case ..<60:  return "Comfortable"
        case ..<80:  return "Slightly humid"
        default:     return "High — the air feels moist"
        }
    }

    private var feelsLikeSubtitle: String {
        "Adjusted for wind\nand humidity"
    }

    private var pressureSubtitle: String {
        switch pressureMb {
        case ..<1000: return "Low pressure system"
        case ..<1020: return "Normal atmospheric\npressure"
        default:      return "High pressure system"
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                WeatherDetailCard(
                    icon: "eye",
                    title: "Visibility",
                    value: "\(Int(visibilityKm)) km",
                    subtitle: visibilitySubtitle
                )
                WeatherDetailCard(
                    icon: "humidity",
                    title: "Humidity",
                    value: "\(humidity)%",
                    subtitle: humiditySubtitle
                )
            }

            HStack(spacing: 12) {
                WeatherDetailCard(
                    icon: "thermometer.medium",
                    title: "Feels Like",
                    value: "\(Int(feelsLikeC))°",
                    subtitle: feelsLikeSubtitle
                )
                WeatherDetailCard(
                    icon: "gauge.medium",
                    title: "Pressure",
                    value: "\(Int(pressureMb)) mb",
                    subtitle: pressureSubtitle
                )
            }
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    ZStack {
        LinearGradient(colors: [.blue, .teal], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        WeatherDetailGrid(visibilityKm: 10, humidity: 86, feelsLikeC: 9, pressureMb: 1013)
    }
}
