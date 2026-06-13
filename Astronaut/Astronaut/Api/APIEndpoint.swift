//
//  APIEndpoint.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation

enum APIEndpoint {
    case getData
    case getDetails(id: Int)
}

extension APIEndpoint: RequestBuilder {
    var urlRequest: URLRequest {
        
        var url: String = WEB_SERVICE.BASE_URL
        
        switch self {
        case .getData:
            break
        case .getDetails(let id):
            url += "\(id)"
        }
        
        guard let url = URL(string: url)
            else {preconditionFailure("Invalid URL format")}
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 20000

        return request
    }
}
