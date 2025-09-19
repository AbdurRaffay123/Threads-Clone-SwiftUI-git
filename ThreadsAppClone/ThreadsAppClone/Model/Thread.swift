//
//  Thread.swift
//  ThreadsAppClone
//
//  Created by Dev on 29/08/2025.
//

import Firebase
import FirebaseFirestoreSwift

struct Thread: Identifiable, Codable{
    @DocumentID var threadID: String?
    let ownerUid: String
    let caption: String
    var likes: Int
    let timestamp: Timestamp
    
    var id: String{
        return threadID ?? NSUUID().uuidString
    }
    
    var user: User?
}
