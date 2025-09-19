//
//  AuthService.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Firebase
import FirebaseFirestoreSwift

class AuthService{
    
    @Published var userSession: FirebaseAuth.User?
    static let shared = AuthService()
    
    init(){
        self.userSession = Auth.auth().currentUser
    }
    
    @MainActor
    func login(withEmail email: String, password: String) async throws{
        do{
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            self.userSession = result.user
            try await UserServices.shared.fetchCurrentUser()
        } catch{
            print("DEBUG: Failed to LogIsn User with error: \(error.localizedDescription)")
        }
    }
     
    func createUser(fullName: String, username: String, withEmail email: String, password: String) async throws{
         do{
             let result = try await Auth.auth().createUser(withEmail: email, password: password)
             self.userSession = result.user 
             try await uploadUseData(fullName: fullName, username: username, withEmail: email, id: result.user.uid)
         } catch{
             print("DEBUG: Failed to Create User with error: \(error.localizedDescription)")
         }
    }
    
    func signOut(){
        try? Auth.auth().signOut() //signout from backend
        self.userSession = nil //removes locally and updates routes
        UserServices.shared.reset() //sets current user  to nil
    }
    
    @MainActor
    private func uploadUseData(fullName: String, username: String, withEmail email: String, id: String) async throws{
        let user = User(id: id, fullname: fullName, username: username, email: email)
        guard let userData = try? Firestore.Encoder().encode(user) else { return }
        try await Firestore.firestore().collection("users").document(id).setData(userData)
        UserServices.shared.currentUser = user
    }
    
}
