//
//  RootView.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import SwiftUI

struct RootView: View {
    
    @ObservedObject private var appSetting = AppSetting.shared
    
    var body: some View {
        ZStack{
            switch appSetting.currentView {
            case .Splash:
                SplashView()
            case .Home:
                HomeView()
            }
        }
        .frame(maxWidth:.infinity, maxHeight: .infinity)
        .edgesIgnoringSafeArea(.all)
    }
}

struct FlatLinkStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}
