import Foundation

class FakeProvider: DataProvider {
    
    func obtenerDatos(completion: @escaping (ParametrosMotor?) -> Void) {
        
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.5) {
            
            do {
                let data = try ParametrosMotor(
                    velocidad: Double.random(in: 1000...2000),
                    corriente: Double.random(in: 10...50),
                    voltaje: Double.random(in: 200...240),
                    power: Double.random(in: 1...5),
                    estado: ["RUN", "DONE", "FAULT", "ALERT"].randomElement()!
                )
                
                completion(data)
                
            } catch {
                print("Error creando datos:", error)
                completion(nil)
            }
        }
    }
}