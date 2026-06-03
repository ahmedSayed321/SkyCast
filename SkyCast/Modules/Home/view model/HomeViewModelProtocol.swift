//
//  HomeViewModelProtocol.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation
import Combine

protocol HomeViewModelProtocol: AnyObject {
    var currentWeather: CurrentWeather? { get }
    var locationWeather: Location? { get }
    var isLoading: Bool { get }
    var errorMessage: String? { get }
    var highTempC: Double? { get }
    var lowTempC: Double? { get }
    var dailyForecasts: [DayForecast] { get }
    
    func fetchWeather()
    func loadMockData()
}
