//
//  EditProfileViewModel.swift
//  ThreadsAppClone
//
//  Created by Dev on 28/08/2025.
//

import SwiftUI
import PhotosUI

class EditProfileViewModel: ObservableObject{
    
    @Published var profileImage: Image?
    private var uiImage: UIImage?
    
    @Published var selectedItem: PhotosPickerItem?{
        didSet{
            Task { await loadImage() }
        }
    }
    
    func updateUserData() async throws {
        try await uploadProfileImage()      
    }
    
    @MainActor
    private func loadImage() async {
        guard let item = selectedItem else {return}
        guard let data = try? await item.loadTransferable(type: Data.self) else {return}
        guard let uiImage = UIImage(data: data) else {return}
        self.uiImage = uiImage
        self.profileImage = Image(uiImage: uiImage)
    }
    
    @MainActor
    private func uploadProfileImage() async throws{
        guard let image = self.uiImage else { return }
        guard let imageURL = try? await ImageUploader.imageUpload(image) else { return }
        try await UserServices.shared.updateUserrPrfoleImage(withImageURL: imageURL)
    }
}
