//
//  FeedViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 29/08/2025.
//

import Foundation

@MainActor
class FeedViewModel: ObservableObject{
    @Published var threads = [Thread]()
    
    init(){
        Task { try await fetchThreads() }
    }
    
    func fetchThreads() async throws{
        self.threads  = try await ThreadService.fetchThreads()
        try await fetchThreadsUser()
    }
    
    func fetchThreadsUser() async throws {
        for i in 0..<threads.count{
            let thread = threads[i]
            let ownerId = thread.ownerUid
            let threadUser = try await UserServices.fetchThreadUser(withUid: ownerId)
            
            threads[i].user = threadUser
        }
    }
}
