//
//  ContentView.swift
//  DependencyInjectionURLSessionListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//

import SwiftUI
/**
 🎨 Step 5: SwiftUI View
 Views/UserListView.swift
 */
struct ContentView: View {
    @StateObject private var viewModel: UserViewModel
    
    init(viewModel: UserViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        NavigationView{
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                }else if let error = viewModel.errorMessage {
                    Text("Error: \(error)")
                }else {
                    List(viewModel.users){ user in
                        VStack(alignment: .leading) {
                            Image(systemName: "globe")
                                .imageScale(.small)
                                .foregroundStyle(.tint)
                            Text(user.name)
                                .font(.headline)
                            Text(user.email)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .navigationTitle("Users")
                    }
                    /**
                     .task {} is SwiftUI equivalent of LaunchedEffect.
                     
                    .task {
                        if viewModel.users.isEmpty {
                            await viewModel.loadUsers()
                        }
                    */
                    //}
                }
            }
        }
      
    }
}

#Preview {
    //Create a service
    let service = UserServiceImpl()
    
    //Inject into ViewModel
    let viewModel = UserViewModel(userService: service)
    
    //Inject into View
    ContentView(viewModel: viewModel)
}

