//
//  Network.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation

class Network : NetworkProtocol{
    
    func fetchCurrentWeather(lat: Double, lon: Double, completion: @escaping (WeatherResponse) -> Void) {
        
        guard let url = URL(string: "\(ApiConst.baseUrl)/forecast.json?\(ApiConst.apiKey)q=\(lat),\(lon)&days=3&aqi=yes&alerts=no") else{return}
        
        let req = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: req) { data, response, error in
            
            if let error = error {
                print(error.localizedDescription)
                return
            }
            
            guard let data = data else{
                return
            }
            
            do{
                let response = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(response)
            }catch{
                print(error.localizedDescription)
            }
            
        }.resume()

    }
}
