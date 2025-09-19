//
//  CreateThreadViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 29/08/2025.
//

import Foundation
import Firebase
import FirebaseFirestoreSwift

class CreateThreadViewModel: ObservableObject{
    
    func uploadThread(caption: String) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let thread = Thread(ownerUid: uid, caption: caption, likes: 0, timestamp: Timestamp())
        try await ThreadService.uploadThread(thread)
    }
}
