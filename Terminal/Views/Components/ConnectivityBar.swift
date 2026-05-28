import SwiftUI

struct ConnectivityBar: View {
    
    let state: ConnectivityState
    
    var body: some View {
        
        HStack(spacing: 12) {
            
            connectionDot("BLE", state.ble)
            connectionDot("EDGE", state.edge)
            connectionDot("VFD", state.vfd)
            connectionDot("SCADA", state.scada)
        }
    }
}

extension ConnectivityBar {
    
    func connectionDot(
        _ title: String,
        _ quality: ConnectionQuality
    ) -> some View {
        
        HStack(spacing: 4) {
            
            Circle()
                .fill(colorFor(quality))
                .frame(width: 10, height: 10)
            
            Text(title)
                .font(.system(size: 11, weight: .bold))
        }
    }
    
    func colorFor(_ quality: ConnectionQuality) -> Color {
        
        switch quality {
        case .connected:
            return .green
            
        case .warning:
            return .orange
            
        case .disconnected:
            return .red
        }
    }
}