import Foundation

struct ParametrosMotor {
    
    let velocidad: Double
    let corriente: Double
    let voltaje: Double
    let power: Double
    let estado: String
    
    init(velocidad: Any, corriente: Any, voltaje: Any, power: Any, estado: String) throws {
        
        self.velocidad = try ParametrosMotor.validarFloat(velocidad, campo: "velocidad")
        self.corriente = try ParametrosMotor.validarFloat(corriente, campo: "corriente")
        self.voltaje = try ParametrosMotor.validarFloat(voltaje, campo: "voltaje")
        self.power = try ParametrosMotor.validarFloat(power, campo: "power")
        self.estado = try ParametrosMotor.validarEstado(estado)
    }
    
    static func validarFloat(_ valor: Any, campo: String) throws -> Double {
        if let num = valor as? Double {
            return num
        }
        if let num = valor as? Int {
            return Double(num)
        }
        throw NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "\(campo) debe ser numero"])
    }
    
    static func validarEstado(_ estado: String) throws -> String {
        let estadosPermitidos = ["RUN", "DONE", "FAULT", "ALERT"]
        let estadoUpper = estado.uppercased()
        
        if !estadosPermitidos.contains(estadoUpper) {
            throw NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Estado invalido"])
        }
        
        return estadoUpper
    }
}