//
//  Timestamp.swift
//  ThreadsAppClone
//
//  Created by Dev on 01/09/2025.
//

import Foundation
import Firebase

extension Timestamp {
    
    func timestampString() -> String{
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.second, .minute, .hour, .day, .weekOfMonth]
        formatter.maximumUnitCount = 1
        formatter.unitsStyle = .abbreviated
        return formatter.string(from: self.dateValue(), to: Date()) ?? ""
    }
}
