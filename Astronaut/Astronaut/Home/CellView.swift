//
//  CellView.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import SwiftUI

struct CellView: View {
    
    var data: Astronaut
    
    var body: some View {
        NavigationLink (
            destination: DetailsView(id: data.id),
            label: {
                HStack{
                    if self.data.profileImageThumbnail.count > 0 {
                        CustomImageView(urlString: self.data.profileImageThumbnail)
                    }
                    
                    VStack {
                        Text(data.name)
                            .font(.system(size: 15))
                            .fontWeight(.regular)
                            .foregroundColor(Color.black)
                        
                        Text(data.nationality)
                            .font(.system(size: 15))
                            .fontWeight(.regular)
                            .foregroundColor(Color.black)
                    }
                }
                //.frame(height: 50)
            }
        )
        .buttonStyle(FlatLinkStyle())
    }
}
