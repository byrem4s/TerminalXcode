import Foundation
import SwiftUI

enum AlarmSeverity: String, Codable {
    case warning
    case fault
}

enum RiskLevel: String, Codable {
    case low = "LOW RISK"
    case medium = "MEDIUM RISK"
    case high = "HIGH RISK"
}

struct AlarmModel: Identifiable, Codable, Equatable {
    
    let id: UUID
    
    let title: String
    let code: String
    
    let severity: AlarmSeverity
    
    let timestamp: Date
    
    let isActive: Bool
    let acknowledged: Bool
    
    let risk: RiskLevel
    
    let possibleCause: String
    let recommendation: String
    
    let register: Int
    let bit: Int
    
    init(
        title: String,
        code: String,
        severity: AlarmSeverity,
        timestamp: Date = Date(),
        isActive: Bool = true,
        acknowledged: Bool = false,
        risk: RiskLevel,
        possibleCause: String,
        recommendation: String,
        register: Int,
        bit: Int
    ) {
        self.id = UUID()
        self.title = title
        self.code = code
        self.severity = severity
        self.timestamp = timestamp
        self.isActive = isActive
        self.acknowledged = acknowledged
        self.risk = risk
        self.possibleCause = possibleCause
        self.recommendation = recommendation
        self.register = register
        self.bit = bit
    }
}