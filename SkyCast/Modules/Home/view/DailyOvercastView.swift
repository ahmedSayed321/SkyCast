//
//  DailyOvercastView.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import SwiftUI

struct DailyOvercastView: View {
    let dayForecast: DayForecast

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                header

                if dayForecast.hourly.isEmpty {
                    Text("No hourly forecast available")
                        .foregroundColor(.secondary)
                        .padding(.top, 40)
                } else {
                    hourlySection
                }

                Spacer(minLength: 40)
            }
            .padding()
        }
        .navigationTitle(dayForecast.label)
        .navigationBarTitleDisplayMode(.inline)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.16), Color.white]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }

    private var header: some View {
        VStack(spacing: 12) {
            Text(dayForecast.dateString)
                .font(.headline)
                .foregroundColor(.secondary)

            HStack(spacing: 16) {
                AsyncImage(url: URL(string: "https:\(dayForecast.conditionIcon)")) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFit()
                    default:
                        Image(systemName: "cloud.sun.fill")
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.blue)
                    }
                }
                .frame(width: 44, height: 44)

                VStack(alignment: .leading, spacing: 6) {
                    Text(dayForecast.label)
                        .font(.title)
                        .fontWeight(.bold)
                    Text(dayForecast.displayRange)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            .padding()
            .background(Color.white.opacity(0.12))
            .cornerRadius(16)
        }
    }

    private var hourlySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Hourly Forecast")
                .font(.headline)
                .padding(.horizontal, 4)

            ForEach(dayForecast.hourly) { hour in
                HourlyForecastRow(hour: hour)
            }
        }
    }
}

struct HourlyForecastRow: View {
    let hour: HourlyForecast

    private var hourText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        if let date = formatter.date(from: hour.time) {
            let output = DateFormatter()
            output.dateFormat = "ha"
            output.amSymbol = "AM"
            output.pmSymbol = "PM"
            return output.string(from: date)
        }
        return hour.time
    }

    var body: some View {
        HStack(spacing: 16) {
            Text(hourText)
                .font(.headline)
                .foregroundColor(.primary)
                .frame(width: 60, alignment: .leading)

            AsyncImage(url: URL(string: "https:\(hour.condition.icon)")) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().scaledToFit()
                default:
                    Image(systemName: "cloud.sun.fill")
                        .foregroundColor(.blue)
                }
            }
            .frame(width: 32, height: 32)

            VStack(alignment: .leading, spacing: 4) {
                Text(hour.condition.text)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                Text("Wind: \(Int(hour.windKph)) kph  •  Humidity: \(hour.humidity)%")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text("\(Int(hour.tempC))°")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
        }
        .padding()
        .background(Color.white.opacity(0.12))
        .cornerRadius(16)
    }
}

#Preview {
    let sampleHourly = (0..<8).map { index in
        HourlyForecast(time: "2026-06-03 \(String(format: "%02d", 6 + index)):00", timeEpoch: 0, tempC: Double(16 + index), condition: WeatherCondition(text: "Partly cloudy", icon: "//cdn.weatherapi.com/weather/64x64/day/116.png", code: 1003), windKph: 10, humidity: 70, pressureMb: 1012, visKm: 10, chanceOfRain: 10, chanceOfSnow: 0)
    }

    DailyOvercastView(dayForecast: DayForecast(label: "Today", dateString: "June 3", conditionIcon: "//cdn.weatherapi.com/weather/64x64/day/116.png", lowC: 12, highC: 24, absoluteLow: 12, absoluteHigh: 24, hourly: sampleHourly))
}
