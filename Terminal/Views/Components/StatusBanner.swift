import SwiftUI

struct StatusBanner: View {
    
    var body: some View {
        
        Text("Press for Control : Drive is Ready")
            .font(.system(size: 15, weight: .bold))
            .foregroundColor(.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.yellow)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .padding(.horizontal)
    }
}