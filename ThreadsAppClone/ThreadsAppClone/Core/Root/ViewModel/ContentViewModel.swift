//
//  ContentViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Foundation
import Combine
import Firebase

class ContentViewModel: ObservableObject{
    @Published var userSession: FirebaseAuth.User?
    private var cancellabels = Set<AnyCancellable>()
    
    init(){
        setupSubscriber()
    }
    private func setupSubscriber(){
        AuthService.shared.$userSession.sink { [weak self] userSession in
            self?.userSession = userSession
        }.store(in: &cancellabels)
    }
}
