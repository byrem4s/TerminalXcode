import Foundation

class AlarmProvider: ObservableObject {
    
    @Published var alarms: [AlarmModel] = []
    
    private let bleManager: BLEManager
    
    init(bleManager: BLEManager) {
        
        self.bleManager = bleManager
        
        configure()
    }
}

extension AlarmProvider {
    
    private func configure() {
        
        bleManager.onAlarmWordsReceived = { [weak self] payload in
            
            DispatchQueue.main.async {
                self?.process(payload)
            }
        }
    }
}

extension AlarmProvider {
    
    private func process(_ payload: AlarmPayload) {
        
        var newAlarms: [AlarmModel] = []
        
        for (bit, model) in AlarmDictionary.warnings {
            
            if isBitSet(payload.warningWord1, bit: bit) {
                newAlarms.append(model)
            }
        }
        
        for (bit, model) in AlarmDictionary.faults {
            
            if isBitSet(payload.alarmWord1, bit: bit) {
                newAlarms.append(model)
            }
        }
        
        alarms = newAlarms
    }
}

extension AlarmProvider {
    
    private func isBitSet(_ value: UInt32, bit: Int) -> Bool {
        value & (1 << bit) != 0
    }
}