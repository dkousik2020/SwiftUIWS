//
//  SplashService.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Combine
import SwiftUI

protocol SplashService {
    var apiSession: APIService {get}
    func getData() -> AnyPublisher<SplashResponse, APIError>
}

extension SplashService {
    func getData() -> AnyPublisher<SplashResponse, APIError> {
        return apiSession.request(with: APIEndpoint.getData).eraseToAnyPublisher()
    }
}
