//
//  UserContentListViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 29/08/2025.
//

import Foundation

class UserContentListViewModel: ObservableObject{
    @Published var threads = [Thread]()
    var user: User
    
    init(user: User){
        self.user = user
        Task { try await fetchUserThreads() }
    }
    
    @MainActor
    func fetchUserThreads() async throws {
        var threads = try await ThreadService.fetchUserThread(uid: user.id)
        for i in 0..<threads.count{
            threads[i].user = self.user
        }
        self.threads = threads
    }
}
