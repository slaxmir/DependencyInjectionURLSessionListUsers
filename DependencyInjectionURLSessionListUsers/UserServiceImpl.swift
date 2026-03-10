import Foundation
//
//  UserServiceImpl.swift
//  DependencyInjectionViewModelListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//
/**
 🌐 Step 3: Service Implementation (Retrofit Equivalent)
 Services/UserServiceImpl.swift
 This is the iOS equivalent of:

 Retrofit + GsonConverterFactory
 */
class UserServiceImpl: UserService{
    private let baseURL = "https://jsonplaceholder.typicode.com/users"
    
    func fetchUsers()async throws -> [User] {
        guard let url = URL(string: baseURL) else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let users = try JSONDecoder().decode([User].self, from: data)
        
        return users
        
    }
}


