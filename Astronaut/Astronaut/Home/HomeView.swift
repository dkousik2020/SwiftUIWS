//
//  HomeView.swift
//  Astronaut
//
//  Created by Kousik Das on 19/05/23.
//

import SwiftUI

struct HomeView: View {
    
    @ObservedObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            VStack{
                HStack{
                    Button {
                        self.viewModel.getSort()
                    } label: {
                        HStack{
                            Text("sort")
                                .font(.system(size: 15))
                                .fontWeight(.regular)
                                .foregroundColor(Color.black)
                        }
                        .frame(width: 120, height: 40, alignment: .center)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.green, lineWidth: 2)
                        )
                    }
                }
                ScrollView(.vertical, showsIndicators: false) {
                    ForEach(self.viewModel.getList(), id: \.self) { element in
                        CellView(data: element)
                    }
                }
                .padding()
                .navigationBarHidden(true)
            }
            .padding(.top, 40)
        }
    }
}
