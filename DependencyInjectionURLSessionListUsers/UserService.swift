import Foundation
//
//  UserService.swift
//  DependencyInjectionViewModelListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//
/**
 🔌 Step 2: Service Protocol (DI Contract)
 Services/UserService.swift
 Like Android repository interface.
 */
protocol UserService{
    func fetchUsers() async throws ->[User]
}
