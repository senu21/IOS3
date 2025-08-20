import Foundation

class AuthViewModel: ObservableObject {
    @Published var isLoggedIn = false
    @Published var username: String = ""
    
    func login() {
        // ✅ Just accept any input
        if !username.isEmpty {
            isLoggedIn = true
        }
    }
    
    func logout() {
        isLoggedIn = false
        username = ""
    }
}
