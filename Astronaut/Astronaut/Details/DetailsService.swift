//
//  DetailsService.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Combine
import SwiftUI

protocol DetailsService {
    var apiSession: APIService {get}
    func getDetails(id: Int) -> AnyPublisher<DetailsResponse, APIError>
}

extension DetailsService {
    func getDetails(id: Int) -> AnyPublisher<DetailsResponse, APIError> {
        return apiSession.request(with: APIEndpoint.getDetails(id: id)).eraseToAnyPublisher()
    }
}
