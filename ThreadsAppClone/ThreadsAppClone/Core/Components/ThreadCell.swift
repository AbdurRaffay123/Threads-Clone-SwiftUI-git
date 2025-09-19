//
//  ThreadCell.swift
//  ThreadsAppClone
//
//  Created by Dev on 25/08/2025.
//

import SwiftUI

struct ThreadCell: View {

    let thread: Thread
    
    var body: some View {
        VStack{
            HStack{
                ProfileImageView(user: thread.user, size: .small)
                VStack(alignment: .leading, spacing: 4){
                    HStack{
                        Text(thread.user?.username ?? "").font(.footnote).fontWeight(.semibold)
                        Spacer()
                        Text(thread.timestamp.timestampString()).font(.caption).foregroundColor(Color(.systemGray3))
                        Button{} label: {
                            Image(systemName: "ellipsis").foregroundColor(Color(.systemGray3))
                        }
                    }
                    Text(thread.caption).font(.footnote).multilineTextAlignment(.leading)
                    
                    HStack{
                        Button{}  label: {
                            Image(systemName: "heart")
                        }
                        Button{}  label: {
                            Image(systemName: "bubble.right")
                        }
                        Button{}  label: {
                            Image(systemName: "arrow.rectanglepath")
                        }
                        Button{}  label: {
                            Image(systemName: "paperplane")
                        }
                    }.foregroundColor(.black).padding(.vertical, 8)
                    
                }
            }
            Divider()
        }.padding()
    }
}

#Preview {
        ThreadCell(thread: DeveloperPreview.shared.thread)
}
