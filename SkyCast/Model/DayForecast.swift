//
//  DayForecast.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation

struct DayForecast: Identifiable {
    let id = UUID()
    let label: String        // "Today", "Tomorrow", or actual weekday label
    let dateString: String
    let conditionIcon: String
    let lowC: Double
    let highC: Double
    let absoluteLow: Double  // for bar scaling
    let absoluteHigh: Double
    let hourly: [HourlyForecast]

    init(
        label: String,
        dateString: String = "",
        conditionIcon: String,
        lowC: Double,
        highC: Double,
        absoluteLow: Double,
        absoluteHigh: Double,
        hourly: [HourlyForecast] = []
    ) {
        self.label = label
        self.dateString = dateString
        self.conditionIcon = conditionIcon
        self.lowC = lowC
        self.highC = highC
        self.absoluteLow = absoluteLow
        self.absoluteHigh = absoluteHigh
        self.hourly = hourly
    }
}

extension DayForecast {
    var displayRange: String {
        "\(Int(lowC))° / \(Int(highC))°"
    }
}
