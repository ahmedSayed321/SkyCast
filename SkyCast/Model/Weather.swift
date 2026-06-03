//
//  Weather.swift
//  SkyCast
//
//  Created by Me3bed on 02/06/2026.
//

import Foundation

struct WeatherResponse: Codable {
    let location: Location
    let current: CurrentWeather
    let forecast: Forecast
}

struct Location: Codable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let tzId: String


    enum CodingKeys: String, CodingKey {
        case name
        case region
        case country
        case lat
        case lon
        case tzId = "tz_id"
    }
}

struct CurrentWeather: Codable {
    let tempC: Double
    let tempF: Double
    let isDay: Int
    let condition: WeatherCondition

    let windMph: Double
    let windKph: Double
    let windDegree: Int
    let windDir: String

    let pressureMb: Double
    let pressureIn: Double

    let precipMm: Double
    let precipIn: Double

    let humidity: Int
    let cloud: Int

    let feelslikeC: Double
    let feelslikeF: Double

    let windchillC: Double
    let windchillF: Double

    let heatindexC: Double
    let heatindexF: Double

    let dewpointC: Double
    let dewpointF: Double

    let visKm: Double
    let visMiles: Double

    let uv: Double

    let gustMph: Double
    let gustKph: Double

    let willItRain: Int
    let chanceOfRain: Int

    let willItSnow: Int
    let chanceOfSnow: Int

    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case tempF = "temp_f"
        case isDay = "is_day"
        case condition

        case windMph = "wind_mph"
        case windKph = "wind_kph"
        case windDegree = "wind_degree"
        case windDir = "wind_dir"

        case pressureMb = "pressure_mb"
        case pressureIn = "pressure_in"

        case precipMm = "precip_mm"
        case precipIn = "precip_in"

        case humidity
        case cloud

        case feelslikeC = "feelslike_c"
        case feelslikeF = "feelslike_f"

        case windchillC = "windchill_c"
        case windchillF = "windchill_f"

        case heatindexC = "heatindex_c"
        case heatindexF = "heatindex_f"

        case dewpointC = "dewpoint_c"
        case dewpointF = "dewpoint_f"

        case visKm = "vis_km"
        case visMiles = "vis_miles"

        case uv

        case gustMph = "gust_mph"
        case gustKph = "gust_kph"

        case willItRain = "will_it_rain"
        case chanceOfRain = "chance_of_rain"

        case willItSnow = "will_it_snow"
        case chanceOfSnow = "chance_of_snow"
    }
}

struct Forecast: Codable {
    let forecastday: [ForecastDay]
}

struct ForecastDay: Codable {
    let date: String
    let dateEpoch: Int
    let day: ForecastDaySummary
    let hour: [HourlyForecast]

    enum CodingKeys: String, CodingKey {
        case date
        case dateEpoch = "date_epoch"
        case day
        case hour
    }
}

struct ForecastDaySummary: Codable {
    let maxtempC: Double
    let mintempC: Double
    let avgtempC: Double
    let condition: WeatherCondition

    enum CodingKeys: String, CodingKey {
        case maxtempC = "maxtemp_c"
        case mintempC = "mintemp_c"
        case avgtempC = "avgtemp_c"
        case condition
    }
}

struct HourlyForecast: Codable, Identifiable {
    let id = UUID()
    let time: String
    let timeEpoch: Int
    let tempC: Double
    let condition: WeatherCondition
    let windKph: Double
    let humidity: Int
    let pressureMb: Double
    let visKm: Double
    let chanceOfRain: Int
    let chanceOfSnow: Int

    enum CodingKeys: String, CodingKey {
        case time
        case timeEpoch = "time_epoch"
        case tempC = "temp_c"
        case condition
        case windKph = "wind_kph"
        case humidity
        case pressureMb = "pressure_mb"
        case visKm = "vis_km"
        case chanceOfRain = "chance_of_rain"
        case chanceOfSnow = "chance_of_snow"
    }
}

struct WeatherCondition: Codable {
    let text: String
    let icon: String
    let code: Int
}
