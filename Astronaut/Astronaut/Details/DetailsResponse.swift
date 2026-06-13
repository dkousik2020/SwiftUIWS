//
//  DetailsResponse.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import Foundation

struct DetailsResponse: Decodable {
    var id: Int
    var name: String
    var nationality: String
    var profileImageThumbnail: String
    var bio: String
    var dateOfBirth: String
}
