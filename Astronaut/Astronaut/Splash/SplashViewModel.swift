//
//  SplashViewModel.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation
import Combine

class SplashViewModel: ObservableObject, SplashService {
    
    var appSetting = AppSetting.shared
    
    internal var apiSession: APIService = APISession()
    var cancellables = Set<AnyCancellable>()
    
    func getData(){
        let cancellable = self.getData()
            .sink(receiveCompletion: { result in
                switch result {
                case .failure(let error):
                    print("Handle error: \(error)")
                case .finished:
                    break
                }
            }) {
                (detail) in
                self.appSetting.astronautslist = detail.results
                self.appSetting.currentView = .Home
        }
        cancellables.insert(cancellable)
    }
}
