//
//  NetworkProtocol.swift
//  SkyCast
//
//  Created by Me3bed on 02/06/2026.
//

import Foundation

protocol NetworkProtocol{
    
    func fetchCurrentWeather(lat:Double,lon:Double, completion:@escaping (WeatherResponse)->Void)
    
    
    
}
