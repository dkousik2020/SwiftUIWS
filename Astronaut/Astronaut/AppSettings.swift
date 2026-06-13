//
//  AppSettings.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation

class AppSetting: ObservableObject {
    
    static let shared = AppSetting()
    private init() {}
    
    @Published public var currentView: CurrentView = .Splash
    @Published public var astronautslist: [Astronaut] = []
}
