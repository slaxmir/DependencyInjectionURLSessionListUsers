import Foundation
import Combine
//
//  UserViewModel.swift
//  DependencyInjectionViewModelListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//
/**
 🧠 Step 4: ViewModel (MVVM + DI)
 ViewModels/UserViewModel.swift
 */
@MainActor
class UserViewModel: ObservableObject{
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let userService: UserService
    
    //Dependency Injection via initializer
    //This is constructor Injection = Hilt equivalent.(Hilt constructor injection. - Android)
    init(userService: UserService) {
        self.userService = userService
       /**
        This is closest to Android ViewModel behavior.
        Android:
        init {
           viewModelScope.launch { loadUsers() }
        }
        */
        Task {
                  await loadUsers()
              }
        
    }
    func loadUsers() async {
        isLoading = true
        errorMessage = nil
        
        do {
            users = try await userService.fetchUsers()
        }catch {
            if let urlError = error as? URLError,
               urlError.code == .cancelled {
                isLoading = false
                return // ignore cancellation
            }
            errorMessage = error.localizedDescription
        }
        isLoading = false
        
    }
}



