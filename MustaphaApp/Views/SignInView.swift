import SwiftUI

struct SignInView: View {
    let signInTime: String
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            Text("You signed in at:")
                .font(.title2)
                .foregroundColor(.gray)
            Text(signInTime)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.black)
        }
        .padding()
    }
}

struct SignInView_Previews: PreviewProvider {
    static var previews: some View {
        SignInView(signInTime: "Jan 9, 2026 at 10:00 AM")
    }
}
