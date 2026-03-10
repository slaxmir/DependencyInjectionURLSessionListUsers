//
//  DependencyInjectionURLSessionListUsersApp.swift
//  DependencyInjectionURLSessionListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//

import SwiftUI
//This is your DI container.
@main
struct DependencyInjectionURLSessionListUsersApp: App {
    var body: some Scene {
        WindowGroup {
            //Create a service
            let service = UserServiceImpl()
            
            //Inject into ViewModel
            let viewModel = UserViewModel(userService: service)
            
            //Inject into View
            ContentView(viewModel: viewModel)
        }
    }
}
