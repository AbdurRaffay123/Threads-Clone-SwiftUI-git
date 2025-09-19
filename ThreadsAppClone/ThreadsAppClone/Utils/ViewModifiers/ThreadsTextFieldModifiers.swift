//
//  ThreadsTextFieldModifiers.swift
//  ThreadsAppClone
//
//  Created by Dev on 22/08/2025.
//

import SwiftUI

struct ThreadsTextFieldModifiers: ViewModifier{
    
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal, 24)
    }
}
