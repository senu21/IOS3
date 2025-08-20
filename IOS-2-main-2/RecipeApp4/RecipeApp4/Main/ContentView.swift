import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authVM: AuthViewModel
    
    var body: some View {
        if authVM.isLoggedIn {
            TabBar() // 👈 main app
        } else {
            LoginView()
        }
    }
}
