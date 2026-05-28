import SwiftUI

struct DisplayToolbarButton: View {
    
    let icon: String
    let title: String
    
    let isSelected: Bool
    let isHelp: Bool
    
    var body: some View {
        
        VStack(spacing: 4) {
            
            Image(systemName: icon)
                .font(.system(size: 16))
            
            Text(title)
                .font(.system(size: 11, weight: .medium))
        }
        .foregroundColor(
            isSelected
            ? Color.blue
            : Color.black
        )
        .frame(width: 76, height: 58)
        .background(
            backgroundColor
        )
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
    
    var backgroundColor: Color {
        
        if isHelp {
            return Color.yellow.opacity(0.45)
        }
        
        if isSelected {
            return Color.blue.opacity(0.12)
        }
        
        return Color.gray.opacity(0.10)
    }
}
