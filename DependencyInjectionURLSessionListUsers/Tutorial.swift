//
//  Tutorial.swift
//  DependencyInjectionURLSessionListUsers
//
//  Created by Swarajya Lakshmi R on 27/02/26.
//
/**
 Now we build the iOS equivalent of Retrofit + Hilt + Clean Architecture
 Using:

 ✅ SwiftUI
 ✅ MVVM
 ✅ Dependency Injection
 ✅ URLSession (iOS equivalent of Retrofit)
 ✅ Async/Await (modern Swift)
 ✅ Clean structure

 We will call:

 https://jsonplaceholder.typicode.com/users
 🧠 Android vs iOS Mapping
 | Android   | iOS                   |
 | --------- | --------------------- |
 | Retrofit  | URLSession            |
 | Hilt      | Constructor Injection |
 | Interface | Protocol              |
 | StateFlow | @Published            |
 | ViewModel | ObservableObject      |

 
 🏗 Final Architecture
 Presentation
    ↓
 ViewModel
    ↓
 UserService (Protocol)
    ↓
 UserServiceImpl (URLSession)
 Clean & testable.
 
 UserApp
 │
 ├── Models
 │   └── User.swift
 │
 ├── Services
 │   ├── UserService.swift
 │   └── UserServiceImpl.swift
 │
 ├── ViewModels
 │   └── UserViewModel.swift
 │
 └── Views
     └── UserListView.swift
 📂 Project Structure
 🧠 Interview-Level Explanation

 If interviewer asks:

 “How do you implement dependency injection with network calls in SwiftUI?”

 You say:

 I define a protocol for the service layer, implement it using URLSession with async/await, inject it into the ViewModel via initializer, and compose dependencies in the App entry point.

 That is a senior answer.
 */

