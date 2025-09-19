//
//  UserServices.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Firebase
import FirebaseFirestoreSwift

class UserServices: ObservableObject{
    
    @Published var currentUser: User?
    static let shared = UserServices()
    
    init(){
        Task { try await fetchCurrentUser() }
    }
    
    @MainActor
    func fetchCurrentUser() async throws {
        guard let uid = Auth.auth().currentUser?.uid else  { return }
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        let user = try snapshot.data(as: User.self)
        self.currentUser = user}
    
    func reset(){
        self.currentUser = nil
    }
    
    static func fetchThreadUser(withUid uid: String)  async throws -> User {
        let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
        return try snapshot.data(as: User.self)
    }
    
    static func fetchUsers() async throws -> [User] {
        guard let currentUid = Auth.auth().currentUser?.uid else { return [] }
        let snapshot = try await Firestore.firestore().collection("users").getDocuments()
        let users = try snapshot.documents.compactMap({ try? $0.data(as: User.self) })
        return users.filter({ $0.id != currentUid })
    }
    
    func updateUserrPrfoleImage(withImageURL imageURL: String) async throws {
        guard let currentUid = Auth.auth().currentUser?.uid else  { return }
        try await Firestore.firestore().collection("users").document(currentUid).updateData([
            "profileImageURL" : imageURL
        ])
        self.currentUser?.profileImageURL = imageURL
    }
}
