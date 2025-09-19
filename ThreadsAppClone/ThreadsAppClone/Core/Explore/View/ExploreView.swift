//
//  ExploreView.swift
//  ThreadsAppClone
//
//  Created by Dev on 25/08/2025.
//

import SwiftUI

struct ExploreView: View {
    @State private var searchText = ""
    @StateObject var viewModel = ExploreViewModel()
    var body: some View {
        NavigationStack{
            ScrollView( showsIndicators: false ){
                LazyVStack( alignment: .leading ) {
                    ForEach( viewModel.users ) { user in
                        NavigationLink(value: user){
                            VStack{
                                UserCell(user: user)
                                Divider()
                            }.padding(.vertical)
                        }
                    }
                }
            }.navigationDestination(for: User.self, destination: { user in
                ProfileView(user: user)
            })
            .navigationTitle("Search").searchable(text: $searchText, prompt: "Search")
        }
    }
}

#Preview {
    ExploreView()
}
