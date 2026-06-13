//
//  SplashResponse.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation

struct SplashResponse: Decodable {
    let results: [Astronaut]
}

struct Astronaut: Decodable, Hashable, Identifiable {
    var id: Int
    var name: String
    var profileImageThumbnail: String
    var nationality: String
}
