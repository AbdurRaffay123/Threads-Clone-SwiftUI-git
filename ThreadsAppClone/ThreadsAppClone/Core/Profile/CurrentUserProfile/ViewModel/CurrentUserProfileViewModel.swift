//
//  CurrentUserProfileViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Combine
import SwiftUI
import PhotosUI

class CurrentUserProfileViewModel: ObservableObject{
    
    @Published var currentUser: User?
    private var cancellable = Set<AnyCancellable>()
    
    init(){
        setupSubscriber()
    }
    
    private func setupSubscriber(){
        UserServices.shared.$currentUser.sink { [weak self] user in
            self?.currentUser = user
            print("DEBUG: User in ViewModel from combine is \(user)")
        }.store(in: &cancellable)
    }
    
}
