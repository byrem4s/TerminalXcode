import Foundation
import SwiftUI
import Combine

class AlarmViewModel: ObservableObject {
    
    @Published var alarms: [AlarmModel] = []
    
    private let provider: AlarmProvider
    
    init(provider: AlarmProvider) {
        
        self.provider = provider
        
        configure()
    }
}

extension AlarmViewModel {
    
    private func configure() {
        
        provider.$alarms
            .receive(on: DispatchQueue.main)
            .assign(to: &$alarms)
    }
}

extension AlarmViewModel {
    
    var warnings: [AlarmModel] {
        alarms.filter { $0.severity == .warning }
    }
    
    var faults: [AlarmModel] {
        alarms.filter { $0.severity == .fault }
    }
    
    var activeCount: Int {
        alarms.filter { $0.isActive }.count
    }
}

extension AlarmViewModel {
    
    func clearWarnings() {
        alarms.removeAll { $0.severity == .warning }
    }
    
    func clearFaults() {
        alarms.removeAll { $0.severity == .fault }
    }

    func clearAlarm(_ alarm: AlarmModel) {

        alarms.removeAll {
            $0.id == alarm.id
        }
    }
    
    func acknowledgeAll() {
        
    }
}
