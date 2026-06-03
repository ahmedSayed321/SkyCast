//
//  Network.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation

class Network : NetworkProtocol{
    
    init() {
        print("🌐 Network Service initialized")
    }
    
    func fetchCurrentWeather(lat: Double, lon: Double, completion: @escaping (WeatherResponse) -> Void) {
        
        guard let url = URL(string: "\(ApiConst.baseUrl)/forecast.json?\(ApiConst.apiKey)&q=\(lat),\(lon)&days=3&aqi=yes&alerts=no") else {
            print("❌ Failed to create URL")
            return
        }
                
        let req = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: req) { data, response, error in
            
            if let error = error {
                print("❌ Network Error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("❌ No data received from API")
                return
            }
                        
            do {
                let response = try JSONDecoder().decode(WeatherResponse.self, from: data)
                print("✅ Successfully decoded WeatherResponse")
                print("   Location: \(response.location.name)")
                print("   Temperature: \(response.current.tempC)°C")
                completion(response)
            } catch {
                let responseString = String(data: data, encoding: .utf8) ?? "<unreadable>"
                print("❌ JSON Decoding Error: \(error.localizedDescription)")
                print("❗ Response body: \(responseString)")
            }
            
        }.resume()

    }
}
