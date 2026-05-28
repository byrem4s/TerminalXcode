import Foundation

enum ConnectionQuality {
    case connected
    case warning
    case disconnected
}

struct ConnectivityState {
    
    let ble: ConnectionQuality
    let edge: ConnectionQuality
    let vfd: ConnectionQuality
    let scada: ConnectionQuality
}