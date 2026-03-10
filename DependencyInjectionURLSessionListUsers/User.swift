//
//  User.swift
//  DependencyInjectionViewModelListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//
/**
 Step 1: Model (Matches JSON)
 JSON contains many fields — we only need 3.
 
 Codable → Required for JSON decoding
 */
struct User: Identifiable,Codable{
    let id: Int
    let name: String
    let email: String
}
