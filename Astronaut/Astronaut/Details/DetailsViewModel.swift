//
//  DetailsViewModel.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation
import Combine

class DetailsViewModel: ObservableObject, DetailsService {
    
    var appSetting = AppSetting.shared
    
    internal var apiSession: APIService = APISession()
    var cancellables = Set<AnyCancellable>()
    
    @Published public var name: String = ""
    @Published public var nationality: String = ""
    @Published public var profileImageThumbnail: String = ""
    @Published public var bio: String = ""
    @Published public var dateOfBirth: String = ""
    
    func getDetails(id: Int){
        let cancellable = self.getDetails(id: id)
            .sink(receiveCompletion: { result in
                switch result {
                case .failure(let error):
                    print("Handle error: \(error)")
                case .finished:
                    break
                }
            }) {
                (detail) in
                self.name = detail.name
                self.nationality = detail.nationality
                self.profileImageThumbnail = detail.profileImageThumbnail
                self.bio = detail.bio
                self.dateOfBirth = detail.dateOfBirth
                
        }
        cancellables.insert(cancellable)
    }
}
