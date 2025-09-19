//
//  ProfileView.swift
//  ThreadsAppClone
//
//  Created by Dev on 25/08/2025.
//

import SwiftUI

struct ProfileView: View {
    // @StateObject var viewModel = CurrentUserProfileView()
    let user: User
    
    var body: some View {
        ScrollView(showsIndicators: false){
            VStack {
                ProfileHeaderView(user: user)
                Button{} label: {
                    Text("Follow").font(.subheadline)
                        .fontWeight(.semibold).foregroundColor(.white)
                        .frame(width: 352, height: 32).background(.black)
                        .cornerRadius(8)
                }.padding(.vertical)
                
                //user content  list view
                UserContentListView(user: user)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .padding(.horizontal)
    }
}

#Preview {
    ProfileView(user: DeveloperPreview.shared.user)
}
