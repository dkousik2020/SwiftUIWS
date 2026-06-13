//
//  APIError.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation

enum APIError: Error {
    case decodingError
    case httpError(Int)
    case unknown
}
