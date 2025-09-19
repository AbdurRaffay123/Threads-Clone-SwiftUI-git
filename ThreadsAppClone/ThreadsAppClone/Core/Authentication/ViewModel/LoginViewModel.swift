//
//  LoginViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Foundation

class LoginViewModel: ObservableObject{
    @Published var email = ""
    @Published var password = ""
    
    @MainActor
    func login() async throws{
        try await AuthService.shared.login(withEmail: email, password: password)
    }
}
