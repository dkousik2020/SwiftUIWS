//
//  SplashView.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import SwiftUI

struct SplashView: View {
    
    @ObservedObject private var viewModel = SplashViewModel()
    
    var body: some View {
        ZStack {
            VStack {
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
            }
        }
        .frame(maxWidth:.infinity,maxHeight: .infinity)
        .onAppear(perform: delayScreen)
    }
    
    private func delayScreen() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            viewModel.getData()
        }
    }
}

