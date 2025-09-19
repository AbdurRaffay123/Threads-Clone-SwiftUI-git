//
//  LoginView.swift
//  ThreadsAppClone
//
//  Created by Dev on 22/08/2025.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
    
    var body: some View {
        NavigationStack{

            VStack{
                Spacer()
                Image("threads-seeklogo").resizable().scaledToFit()
                    .frame(width: 120, height: 120).padding()
            
                VStack{
                    TextField("Enter your Email", text: $viewModel.email)
                        .autocapitalization(.none)
                        .modifier(ThreadsTextFieldModifiers())
                    
                    SecureField("Enter your Passworrd", text: $viewModel.password)
                        .modifier(ThreadsTextFieldModifiers())
                    }
                
                NavigationLink{
                    Text("Forgot Password")
                } label: {
                    Text("Forgot Password").font(.footnote).fontWeight(.semibold)
                        .padding(.vertical).padding(.trailing, 28).foregroundColor(.black)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                
                Button{
                    Task { try await viewModel.login()  }
                } label: {
                    Text("Login").modifier(ThreadButtonModifier())
                }
                
                Spacer()
                Divider()
                
                NavigationLink{
                    RegistrationView()
                        .navigationBarBackButtonHidden(true)
                } label: {
                    HStack(spacing: 3){
                        Text("Don't have an account?")
                        Text("Sign Up").fontWeight(.bold)
                    }.foregroundColor(.black).font(.footnote)
                }.padding(.vertical, 16)
            }
        }
    }
}

#Preview {
    LoginView()
}
