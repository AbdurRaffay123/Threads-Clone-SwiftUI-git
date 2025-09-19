//
//  UserCell.swift
//  ThreadsAppClone
//
//  Created by Dev on 25/08/2025.
//

import SwiftUI

struct UserCell: View {
    let user: User
    var body: some View {
        HStack{
            ProfileImageView(user: user, size: .medium)
            VStack(alignment: .leading, spacing: 2){
                Text(user.username).fontWeight(.semibold)
                Text(user.fullname)
            }.font(.footnote)
            
            Spacer()
            
            Text("Follow").font(.subheadline).fontWeight(.semibold)
                .frame(width: 100, height: 40)
                .overlay{
                    RoundedRectangle(cornerRadius: 10).stroke(Color(.systemGray4), lineWidth: 1)
                }
        }.padding(.horizontal)
    }
}

#Preview {
    UserCell(user: DeveloperPreview.shared.user)
}
