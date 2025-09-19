//
//  User.swift
//  ThreadsAppClone
//
//  Created by Dev on 26/08/2025.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: String
    let fullname: String
    let username: String
    let email: String
    var profileImageURL: String?
    var bio: String?
}
