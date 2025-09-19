//
//  RegistrationView.swift
//  ThreadsAppClone
//
//  Created by Dev on 22/08/2025.
//

import SwiftUI

struct RegistrationView: View {
    
    @StateObject var viewModel = RegistrationViewModel()
    
    @Environment(\.dismiss) var dismiss

    var body: some View {
        
        VStack{
            Spacer()
            Image("threads-seeklogo").resizable().scaledToFit()
                .frame(width: 120, height: 120).padding()
            
            VStack{
                TextField("Enter your FullName", text: $viewModel.fullname)
                    .autocapitalization(.none)
                    .modifier(ThreadsTextFieldModifiers())
                
                TextField("Enter your Username", text: $viewModel.username)
                    .autocapitalization(.none)
                    .modifier(ThreadsTextFieldModifiers())
                
                TextField("Enter your Email", text: $viewModel.email)
                    .autocapitalization(.none)
                    .modifier(ThreadsTextFieldModifiers())
                
                SecureField("Enter your Password", text: $viewModel.password)
                    .modifier(ThreadsTextFieldModifiers())
            }
            
            Button{
                Task{ try await viewModel.createUser() }
            } label: {
                Text("Sign Up").modifier(ThreadButtonModifier())
            }.padding(.vertical)
            
            Spacer()
            
            Divider()
            
            Button{ 
                dismiss()
            } label: {
                HStack(spacing: 3){
                    Text("Already have an account?")
                    Text("Sign In").fontWeight(.bold)
                }.foregroundColor(.black).font(.footnote)
            }.padding(.vertical, 16)
        }
    }
}

#Preview {
    RegistrationView()
}
