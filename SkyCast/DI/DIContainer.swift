//
//  DIContainer.swift
//  SkyCast
//
//  Created by Me3bed on 03/06/2026.
//

import Foundation

class DIContainer {
    
    static let shared = DIContainer()
    
    private init() {
        print("🔧 DIContainer initialized")
    }
    
    // MARK: - Singletons
    private lazy var networkService: NetworkProtocol = {
        print("📡 Creating Network Service")
        return Network()
    }()
    
    private lazy var homeViewModelInstance: HomeViewModel = {
        print("🏠 Creating HomeViewModel with Network Service")
        return HomeViewModel(network: self.networkService)
    }()
    
    // MARK: - Factory Methods
    func getNetworkService() -> NetworkProtocol {
        print("🔗 Providing Network Service")
        return networkService
    }
    
    func getHomeViewModel() -> HomeViewModel {
        print("🏠 Providing HomeViewModel")
        return homeViewModelInstance
    }
}
