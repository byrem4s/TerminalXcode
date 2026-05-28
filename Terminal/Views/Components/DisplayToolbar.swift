
import SwiftUI

struct DisplayToolbar: View {
    
    var body: some View {
        
        HStack(spacing: 12) {
            
            toolbarButton(
                icon: "line.3.horizontal.decrease.circle",
                title: "Filter",
                color: Color.blue.opacity(0.15)
            )
            
            toolbarButton(
                icon: "lock.open",
                title: "Access",
                color: Color.blue.opacity(0.15)
            )
            
            toolbarButton(
                icon: "magnifyingglass",
                title: "Search",
                color: Color.gray.opacity(0.12)
            )
            
            toolbarButton(
                icon: "questionmark.circle",
                title: "Help",
                color: Color.yellow.opacity(0.5)
            )
        }
    }
    
    func toolbarButton(
        icon: String,
        title: String,
        color: Color
    ) -> some View {
        
        VStack(spacing: 6) {
            
            Image(systemName: icon)
                .font(.system(size: 15))
            
            Text(title)
                .font(.system(size: 11))
        }
        .foregroundColor(.black)
        .frame(width: 72, height: 52)
        .background(color)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
