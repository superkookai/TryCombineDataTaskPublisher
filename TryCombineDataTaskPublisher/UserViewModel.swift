//
//  UserViewModel.swift
//  TryCombineDataTaskPublisher
//
//  Created by Weerawut Chaiyasomboon on 08/09/2568.
//

import Foundation
import Combine

struct User: Decodable, Identifiable {
    let id: Int
    let name: String
    let email: String
}

struct ErrorForAlert: Error, Identifiable {
    let id = UUID()
    var title = "Error"
    var message = "There was an Error"
    
    init(title: String = "Error", message: String = "There was an Error") {
        self.title = title
        self.message = message
    }
}

@Observable
class UserViewModel {
    var users: [User] = []
    var errorForAlert: ErrorForAlert?
    
    var cancelables = Set<AnyCancellable>()
    
    func fetch() {
        let url = URL(string: "https://jsonplaceholder.typicode.com/users")!
        URLSession.shared.dataTaskPublisher(for: url)
            .map {(data: Data, response: URLResponse) in data }
            .decode(type: [User].self, decoder: JSONDecoder())
            .receive(on: RunLoop.main)
            .sink { [unowned self ] completion in
                if case .failure(let error) = completion {
                    self.errorForAlert = ErrorForAlert(message: "Details: \(error.localizedDescription)")
                }
            } receiveValue: { [unowned self ] data in
                self.users = data
            }
            .store(in: &cancelables)

    }
    
}
