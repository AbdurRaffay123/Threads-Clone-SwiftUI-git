//
//  ProfileThreadFilter.swift
//  ThreadsAppClone
//
//  Created by Dev on 25/08/2025.
//

import Foundation

enum ProfileThreadFilter: Int, CaseIterable, Identifiable{
    case threads
    case replies
   // case likes
    
    var title: String{
        switch self{
        case .threads: return  "Threads"
        case .replies: return  "Replies"
     //   case .likes: return "Likes"
        }
    }
    var id: Int { return self.rawValue }
}
