//
//  ExploreViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Foundation

class ExploreViewModel: ObservableObject{
    
    @Published var users = [User]()
    
    init(){
        Task { try await fetchUsers()  }
    }
    
    @MainActor
    private func fetchUsers() async throws {
        self.users = try await UserServices.fetchUsers()
    }
}
