//
//  APIService.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Combine

protocol APIService {
    func request<T: Decodable>(with builder: RequestBuilder) -> AnyPublisher<T, APIError>
}
