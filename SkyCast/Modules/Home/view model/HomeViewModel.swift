//
//  HomeViewModel.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation


class HomeViewModel : HomeViewModelProtocol{
    
    private var network : NetworkProtocol
    public var currentWeather : CurrentWeather?
    public var locationWeather : Location?
    
    public var lat : Double?
    public var lon : Double?
    
    
    
    init(network: NetworkProtocol) {
        self.network = network
    }
    
    func fetchWeather() {
        let finalLat = self.lat ?? 25.447615
        let finalLon = self.lon ?? 30.555038
        
        
        network.fetchCurrentWeather(lat: finalLat, lon: finalLon) { response in
            
            DispatchQueue.main.async {
                self.currentWeather = response.current
                self.locationWeather = response.location
            }
            
        }
    }
    
    
}
