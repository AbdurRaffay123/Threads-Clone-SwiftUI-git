//
//  PreviewProvider.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Firebase
import SwiftUI

extension PreviewProvider{
    static var dev: DeveloperPreview{
        return DeveloperPreview.shared
    }
}

class DeveloperPreview{
    static let shared = DeveloperPreview()
    
    let user = User(id: NSUUID().uuidString, fullname: "Mark", username: "markopolo", email: "markopolo@gmail.com")
    let thread = Thread(ownerUid: "123", caption: "This is a test thread", likes: 0, timestamp: Timestamp())
}
