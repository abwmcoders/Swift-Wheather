//
//  ContentView.swift
//  Wheather-App
//
//  Created by The-Made on 08/11/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var locationManager = LocationManager()
    var wheatherManager = WhatherManager()
    @State var wheather: ResponseBody?
    
    var body: some View {
        VStack {
            
            if let location = locationManager.location {
                if let wheather = wheather {
                    WeatherView(weather: wheather)                }else {
                    LoadingView()
                        .task {
                            do {
                             wheather =  try await wheatherManager.getCurrentWheather(latitude: location.latitude, longitude: location.longitude)
                                
                            }catch {
                                print("Error getting wheather: \(error)")
                            }
                        }
                }
            }
            else {
                if locationManager.isLoading {
                    LoadingView()
                }else {
                    WelcomeView().environmentObject(locationManager)
                }
            }
            
        }
        .background(Color(hue: 0.613, saturation: 0.865, brightness: 0.475))
        .preferredColorScheme(.dark)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
