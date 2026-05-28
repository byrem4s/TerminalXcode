import SwiftUI

struct ActiveWarningsCard: View {
    
    let count: Int
    
    var body: some View {
        
        let isActive = count > 0
        
        HStack(spacing: 14) {
            
            // 🔥 BARRA LATERAL (ESTADO)
            Rectangle()
                .fill(isActive ? Color.orange : Color.green)
                .frame(width: 6)
            
            // 🔥 CONTENIDO
            VStack(alignment: .leading, spacing: 6) {
                
                Text("ACTIVE WARNINGS")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.gray)
                
                HStack(alignment: .lastTextBaseline, spacing: 6) {
                    
                    Text("\(count)")
                        .font(.system(size: 34, weight: .bold, design: .monospaced))
                        .foregroundColor(isActive ? .orange : .green)
                    
                    Text(isActive ? "ACTIVE" : "OK")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.black.opacity(0.7))
                }
            }
            
            Spacer()
            
            // 🔥 ICONO (feedback rápido)
            Image(systemName: isActive ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                .font(.system(size: 22))
                .foregroundColor(isActive ? .orange : .green)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.black.opacity(0.05))
        )
        .shadow(color: .black.opacity(0.05), radius: 4)
    }
}