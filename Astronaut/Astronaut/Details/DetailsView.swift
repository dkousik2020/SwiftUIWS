//
//  DetailsView.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import SwiftUI

struct DetailsView: View {
    
    @ObservedObject private var viewModel = DetailsViewModel()
    
    public var id: Int
    
    var body: some View {
        VStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack {
                    if self.viewModel.profileImageThumbnail.count > 0 {
                        CustomImageView(urlString: self.viewModel.profileImageThumbnail)
                    }
                    
                    Text(self.viewModel.name)
                        .font(.system(size: 15))
                        .fontWeight(.regular)
                        .foregroundColor(Color.black)
                    
                    Text(self.viewModel.nationality)
                        .font(.system(size: 15))
                        .fontWeight(.regular)
                        .foregroundColor(Color.black)
                        .padding(.top, 10)
                    
                    Text(self.viewModel.dateOfBirth)
                        .font(.system(size: 15))
                        .fontWeight(.regular)
                        .foregroundColor(Color.black)
                        .padding(.top, 10)
                    
                    Text(self.viewModel.bio)
                        .font(.system(size: 15))
                        .fontWeight(.regular)
                        .foregroundColor(Color.black)
                        .padding(.top, 10)
                }
            }
            .padding()
        }
        .padding(.top, 40)
        .onAppear(){
            self.viewModel.getDetails(id: id)
        }
    }
}
