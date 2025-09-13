//
//  ContentView.swift
//  TryCombineDataTaskPublisher
//
//  Created by Weerawut Chaiyasomboon on 08/09/2568.
//

import SwiftUI

struct ContentView: View {
    @State private var userVM = UserViewModel()
    
    var body: some View {
        List(userVM.users) { user in
            VStack(alignment: .leading) {
                Text(user.name)
                Text(user.email)
            }
        }
        .alert(item: $userVM.errorForAlert, content: { error in
            Alert(title: Text(error.title), message: Text(error.message))
        })
        .onAppear {
            userVM.fetch()
        }
    }
}

#Preview {
    ContentView()
}
