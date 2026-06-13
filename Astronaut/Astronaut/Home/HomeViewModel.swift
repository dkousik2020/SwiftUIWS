//
//  HomeViewModel.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation

class HomeViewModel: ObservableObject {
    
    var appSetting = AppSetting.shared
    
    public func getList() -> [Astronaut]{
        return self.appSetting.astronautslist
    }
    
    public func getSort(){
        self.appSetting.astronautslist = self.appSetting.astronautslist.sorted(by: { $0.name < $1.name })
    }
}
