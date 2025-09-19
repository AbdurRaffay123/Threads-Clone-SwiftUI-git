//
//  RegistrationViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Foundation

class RegistrationViewModel: ObservableObject{
   
    @Published var email = ""
    @Published var password = ""
    @Published var username = ""
    @Published var fullname = ""
    
    @MainActor
    func createUser() async throws{
        try await AuthService.shared.createUser(
            fullName: fullname,
            username: username,
            withEmail: email,
            password: password
        )
    }
    
    
}
