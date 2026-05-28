import SwiftUI

struct BottomNavigator: View {
    
    @Binding var selectedTab: Int
    @Binding var activeAlarmsCount: Int // 🔥 AGREGAR
    
    let menuIcons = [
        "house.fill",
        "chart.xyaxis.line",
        "bell.fill",
        "gearshape.fill",
        "stethoscope",
        "wrench.and.screwdriver.fill"
    ]
    
    var body: some View {
        HStack {
            ForEach(0..<menuIcons.count, id: \.self) { index in
                
                Button {
                    selectedTab = index
                } label: {
                    
                    ZStack(alignment: .topTrailing) {
                        
                        Image(systemName: menuIcons[index])
                            .font(.system(size: 20))
                            .foregroundColor(selectedTab == index ? .black : .gray)
                        
                        // 🔥 BADGE
                        if index == 2 && activeAlarmsCount > 0 {
                            Text(activeAlarmsCount > 99 ? "99+" : "\(activeAlarmsCount)")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundColor(.white)
                                .frame(minWidth: 16, minHeight: 16)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 6, y: -6)
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(.vertical, 8)
        .background(
            Color.white.opacity(0.96)
        )
    }
}
