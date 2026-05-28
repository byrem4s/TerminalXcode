import Foundation

struct AlarmDictionary {
    
    static let warnings: [Int: AlarmModel] = [
        
        0: AlarmModel(
            title: "Over Temperature",
            code: "W001",
            severity: .warning,
            risk: .medium,
            possibleCause: "Drive temperature is rising.",
            recommendation: "Inspect cooling and airflow.",
            register: 16919,
            bit: 0
        ),
        
        1: AlarmModel(
            title: "Voltage Warning",
            code: "W002",
            severity: .warning,
            risk: .low,
            possibleCause: "Input voltage fluctuation detected.",
            recommendation: "Verify input supply.",
            register: 16919,
            bit: 1
        )
    ]
    
    static let faults: [Int: AlarmModel] = [
        
        0: AlarmModel(
            title: "Over Current",
            code: "F001",
            severity: .fault,
            risk: .high,
            possibleCause: "Motor current exceeded limit.",
            recommendation: "Inspect motor load and wiring.",
            register: 16899,
            bit: 0
        ),
        
        1: AlarmModel(
            title: "Drive Trip",
            code: "F002",
            severity: .fault,
            risk: .high,
            possibleCause: "Drive entered trip state.",
            recommendation: "Reset drive and inspect logs.",
            register: 16899,
            bit: 1
        )
    ]
}