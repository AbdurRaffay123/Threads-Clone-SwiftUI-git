    //
    //  EditProfileView.swift
    //  ThreadsAppClone
    //
    //  Created by Dev on 25/08/2025.
    //

    import SwiftUI
    import PhotosUI

    struct EditProfileView: View {
        @State private var bio = ""
        @State private var link = ""
        @State private var isPrivate = false
        @Environment(\.dismiss) var dismiss
        @StateObject var viewModel = EditProfileViewModel()
        
        var body: some View {
            NavigationStack{
                ZStack{
                    Color(.systemGroupedBackground).ignoresSafeArea(edges: [.bottom, .horizontal])

                    VStack{
                        HStack{
                            VStack(alignment: .leading){
                                Text("Name").fontWeight(.semibold)
                                Text("Abdullah Ali")
                            }.font(.footnote)
                            
                            Spacer()
                            PhotosPicker(selection: $viewModel.selectedItem){
                                if let image = viewModel.profileImage{
                                    image.resizable().scaledToFill().frame(width: 40, height: 40).clipShape(Circle())
                                } else{
                                    ProfileImageView(user: nil, size: .small)
                                }
                            }
                        }
                        Divider()
                        
                        VStack(alignment: .leading){
                            Text("Bio").fontWeight(.semibold)
                            TextField("Enter your bio...", text: $bio, axis: .vertical)
                        }.font(.footnote)
                        
                        Divider()
                        
                        VStack(alignment: .leading){
                            Text("Link").fontWeight(.semibold)
                            TextField("Add Link...", text: $link)
                        }.font(.footnote)
                        
                        Divider()
                        
                        Toggle("Private Profile", isOn: $isPrivate)
                    }.padding().background(.white)
                        .cornerRadius(10)
                        .overlay{
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color(.systemGray4), lineWidth: 1)
                    }.padding()
                }.navigationTitle("Edit Profile").navigationBarTitleDisplayMode(.inline)
                    .toolbar{
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Cancel") {
                                dismiss()
                            }.font(.subheadline)
                                .foregroundColor(.black)
                        }
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Done") {
                                Task { try await viewModel.updateUserData() }
                                dismiss()
                            }.font(.subheadline)
                                .fontWeight(.semibold).foregroundColor(.black)
                        }
                    }
                }
            }
        }

    #Preview {
        EditProfileView()
    }
