//
//  HomeScreen.swift
//  SkyCast
//
//  Created by Me3bed on 31/05/2026.

import SwiftUI

struct HomeScreen: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                // MARK: - Background (matches Apple Weather blurred photo look)
                backgroundGradient

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {

                        // ── 1. Header: city, temperature, condition, H/L ──
                        if let location = viewModel.locationWeather,
                           let weather  = viewModel.currentWeather {
                            HeaderView(
                                locationName:  location.name,
                                tempC:         weather.tempC,
                                feelsLikeC:    weather.feelslikeC,
                                conditionText: weather.condition.text,
                                conditionIcon: weather.condition.icon,
                                highC:         viewModel.highTempC ?? weather.tempC,
                                lowC:          viewModel.lowTempC  ?? weather.tempC
                            )
                        }

                        // ── Loading indicator ──
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                                .scaleEffect(1.4)
                                .padding(.vertical, 40)
                        }

                        // ── Error message ──
                        if let error = viewModel.errorMessage {
                            Text("⚠️ \(error)")
                                .font(.footnote)
                                .foregroundColor(.white.opacity(0.8))
                                .padding(.horizontal)
                        }

                        // ── 2. 3-Day Forecast card ──
                        if !viewModel.dailyForecasts.isEmpty {
                            ForecastCard(forecasts: viewModel.dailyForecasts) { forecast in
                                DailyOvercastView(dayForecast: forecast)
                            }
                        }

                        // ── 3. Detail tiles grid ──
                        if let weather = viewModel.currentWeather {
                            WeatherDetailGrid(
                                visibilityKm: weather.visKm,
                                humidity:     weather.humidity,
                                feelsLikeC:   weather.feelslikeC,
                                pressureMb:   weather.pressureMb
                            )
                        }

                        Spacer(minLength: 40)
                    }
                }
            }
            .navigationTitle("SkyCast")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                print("🎬 HomeScreen appeared, fetching weather...")
                viewModel.fetchWeather()
            }
        }
    }

    // MARK: - Background
    private var backgroundGradient: some View {
        LinearGradient(
            gradient: Gradient(stops: [
                .init(color: Color(red: 0.50, green: 0.65, blue: 0.80), location: 0.0),
                .init(color: Color(red: 0.60, green: 0.75, blue: 0.85), location: 0.3),
                .init(color: Color(red: 0.70, green: 0.82, blue: 0.88), location: 1.0),
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}
