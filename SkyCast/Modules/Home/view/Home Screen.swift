//
//  Home Screen.swift
//  SkyCast
//
//  Created by Me3bed on 31/05/2026.


import SwiftUI

struct Home_Screen: View {
    
    var viewModel : HomeViewModel
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .onAppear {
                viewModel.fetchWeather()
                
                viewModel.locationWeather?.name
            }
    }
}

//#Preview {
//    Home_Screen()
//}
