//
//  ProfileImageView.swift
//  ThreadsAppClone
//
//  Created by Dev on 25/08/2025.
//

import SwiftUI
import Kingfisher

struct ProfileImageView: View {
    
    enum ProfileImageSize{
        case xxsmall
        case xsmall
        case small
        case medium
        case large
        case xlarge
        
        var dimension: CGFloat{
            switch self{
            case .xxsmall: return  28
            case .xsmall: return  32
            case .small: return  40
            case .medium: return  48
            case .large: return  64
            case .xlarge: return  80
            }
        }
    }
    var user: User?
    let size: ProfileImageSize
    var body: some View {
        
        if let imageUrl = user?.profileImageURL{
            KFImage(URL(string: imageUrl))
                .resizable()
                .scaledToFill()
                .frame(width: size.dimension, height: size.dimension)
                .clipShape(Circle())
        } else{
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: size.dimension, height: size.dimension)
                .clipShape(Circle())
                .foregroundColor(Color(.systemGray4))
        }
    }
}

#Preview {
    ProfileImageView(user: DeveloperPreview.shared.user, size: .medium)
}
