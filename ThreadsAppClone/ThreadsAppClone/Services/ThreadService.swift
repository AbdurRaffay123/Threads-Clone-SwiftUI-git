//
//  ThreadService.swift
//  ThreadsAppClone
//
//  Created by Dev on 29/08/2025.
//

import Foundation
import Firebase
import FirebaseFirestoreSwift

class ThreadService{

   static func uploadThread( _ thread: Thread ) async throws {
       guard let threadData = try? Firestore.Encoder().encode(thread) else { return }
       try await Firestore.firestore().collection("threads").addDocument(data: threadData)
       print("DEBUG: addded in docs")
    }
    
    static func fetchThreads() async  throws -> [Thread] {
        let snapshot = try await Firestore.firestore().collection("threads").order(by: "timestamp", descending: true).getDocuments()
        return snapshot.documents.compactMap({ try? $0.data(as: Thread.self )})
    }
    
    static func fetchUserThread(uid: String) async throws -> [Thread] {
        let snapshot = try await Firestore.firestore().collection("threads").whereField("ownerUid", isEqualTo: uid).getDocuments()
        let threads = snapshot.documents.compactMap({ try? $0.data(as: Thread.self) })
        return threads.sorted(by: { $0.timestamp.dateValue() > $1.timestamp.dateValue() })
    }
}
