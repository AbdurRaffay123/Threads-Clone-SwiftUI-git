//
//  ThreadButtonModifier.swift
//  ThreadsAppClone
//
//  Created by Dev on 22/08/2025.
//

import SwiftUI

struct ThreadButtonModifier: ViewModifier{
    
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .frame(width: 352,height: 44)
            .background(.black).cornerRadius(8)
    }
}
