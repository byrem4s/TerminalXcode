import Foundation

struct ParameterGroup: Identifiable {
    
    let id = UUID()
    
    let name: String
    
    let parameters: [ParameterItem]
}