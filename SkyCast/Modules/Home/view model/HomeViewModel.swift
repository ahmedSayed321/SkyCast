//
//  HomeViewModel.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation
import Combine


class HomeViewModel : HomeViewModelProtocol, ObservableObject {
    
    private var network : NetworkProtocol
    
    // MARK: - Published Properties
    @Published var currentWeather : CurrentWeather?
    @Published var locationWeather : Location?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var highTempC: Double?
    @Published var lowTempC: Double?
    @Published var dailyForecasts: [DayForecast] = []
    
    // MARK: - Public Properties
    public var lat : Double?
    public var lon : Double?
    
    // MARK: - Initialization
    init(network: NetworkProtocol) {
        self.network = network
        print("✅ HomeViewModel initialized with network service")
    }
    
    // MARK: - Methods
    func fetchWeather() {
        let finalLat = self.lat ?? 25.447615
        let finalLon = self.lon ?? 30.555038
        
        print("🌍 Starting weather fetch for coordinates: Lat=\(finalLat), Lon=\(finalLon)")
        
        isLoading = true
        errorMessage = nil
        
        network.fetchCurrentWeather(lat: finalLat, lon: finalLon) { [weak self] response in
            
            DispatchQueue.main.async {
                print("📊 Weather data received:")
                print("   📍 Location: \(response.location.name), \(response.location.country)")
                print("   🌡️ Temperature: \(response.current.tempC)°C")
                print("   🌤️ Condition: \(response.current.condition.text)")
                print("   💨 Wind Speed: \(response.current.windKph) kph")
                print("   💧 Humidity: \(response.current.humidity)%")
                
                self?.currentWeather = response.current
                self?.locationWeather = response.location
                self?.dailyForecasts = self?.buildForecasts(from: response.forecast) ?? []
                self?.highTempC = response.forecast.forecastday.first?.day.maxtempC
                self?.lowTempC = response.forecast.forecastday.first?.day.mintempC
                self?.isLoading = false
                
                print("✨ HomeViewModel updated with new weather data")
            }
            
        }
    }
    
    private func buildForecasts(from forecast: Forecast) -> [DayForecast] {
        forecast.forecastday.enumerated().map { index, forecastDay in
            let low = forecastDay.day.mintempC
            let high = forecastDay.day.maxtempC
            let absoluteLow = forecast.forecastday.map { $0.day.mintempC }.min() ?? low
            let absoluteHigh = forecast.forecastday.map { $0.day.maxtempC }.max() ?? high

            return DayForecast(
                label: dayLabel(for: index, dateString: forecastDay.date),
                dateString: forecastDay.date,
                conditionIcon: forecastDay.day.condition.icon,
                lowC: low,
                highC: high,
                absoluteLow: absoluteLow,
                absoluteHigh: absoluteHigh,
                hourly: forecastDay.hour
            )
        }
    }
    
    private func dayLabel(for index: Int, dateString: String) -> String {
        switch index {
        case 0: return "Today"
        case 1: return "Tomorrow"
        default: return weekdayName(from: dateString)
        }
    }

    private func weekdayName(from dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        guard let date = formatter.date(from: dateString) else {
            return dateString
        }
        let weekdayFormatter = DateFormatter()
        weekdayFormatter.dateFormat = "EEEE"
        return weekdayFormatter.string(from: date)
    }
    
    func loadMockData() {
        highTempC = 24
        lowTempC  = 10
       	
        print("📋 Mock data loaded for preview")
    }
}




