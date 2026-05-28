import SwiftUI

struct SideNavigator: View {
    
    @Binding var selectedTab: Int
    @Binding var activeAlarmsCount: Int
    
    let menuIcons = [
        "house.fill",
        "chart.xyaxis.line",
        "bell.fill",
        "gearshape.fill",
        "stethoscope",
        "wrench.and.screwdriver.fill"
    ]
    
    var body: some View {
        VStack(spacing: 8) {
            
            ForEach(0..<menuIcons.count, id: \.self) { index in
                
                Button {
                    selectedTab = index
                } label: {
                    
                    ZStack(alignment: .topTrailing) {
                        
                        // 🔥 ICON
                        Image(systemName: menuIcons[index])
                            .font(.system(size: 15))
                            .foregroundColor(selectedTab == index ? .black : .gray)
                        
                        // 🔥 BADGE (FIJO, SIN OFFSET RARO)
                        if index == 2 && activeAlarmsCount > 0 {
                            Text(activeAlarmsCount > 99 ? "99+" : "\(activeAlarmsCount)")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundColor(.white)
                                .frame(minWidth: 16, minHeight: 16)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 6, y: -6) // 🔥 leve ajuste
                        }
                    }
                    .frame(width: 34, height: 34) // 🔥 IMPORTANTE
                    .background(Color.white.opacity(0.95))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
        }
        .padding(.vertical, 12)
        .frame(width: 46)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.92))
                .shadow(color: .black.opacity(0.08), radius: 8)
        )
    }
}