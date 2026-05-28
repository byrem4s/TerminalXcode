import Foundation

enum DriveStatus: String {
    
    case running = "Running"
    case runningWarning = "Running with Warning"
    case runningFault = "Running with Fault"
    
    case stopped = "Stopped"
    case stoppedWarning = "Stopped with Warning"
    case stoppedFault = "Stopped with Fault"
    
    case ready = "Ready"
    case readyWarning = "Ready with Warning"
    
    case notReady = "Not Ready"
}

extension DriveStatus {
    
    static func fromStatusWord(_ word: UInt16) -> DriveStatus {
        
        let running = (word & 0x0800) != 0
        let warning = (word & 0x0080) != 0
        let driveReady = (word & 0x0002) != 0
        let trip = (word & 0x0008) == 0
        
        if running {
            
            if trip {
                return .runningFault
            }
            
            if warning {
                return .runningWarning
            }
            
            return .running
        }
        
        if driveReady {
            
            if warning {
                return .readyWarning
            }
            
            return .ready
        }
        
        if warning {
            return .stoppedWarning
        }
        
        if trip {
            return .stoppedFault
        }
        
        return .stopped
    }
}