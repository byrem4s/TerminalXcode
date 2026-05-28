import Foundation
import Combine

class MotorViewModel: ObservableObject {
    
    @Published private var parametros: ParametrosMotor?
    
    private let provider: DataProvider
    
    init(provider: DataProvider) {
        self.provider = provider
    }
    
    func refresh(completion: @escaping () -> Void) {
        provider.obtenerDatos { data in
            DispatchQueue.main.async {
                if let data = data {
                    self.parametros = data
                }
                completion()
            }
        }
    }
    
    var velocidad: String {
        "\(parametros?.velocidad ?? 0)"
    }
    
    var corriente: String {
        "\(parametros?.corriente ?? 0)"
    }
    
    var voltaje: String {
        "\(parametros?.voltaje ?? 0)"
    }
    
    var power: String {
        "\(parametros?.power ?? 0)"
    }
    
    var estado: String {
        parametros?.estado ?? "0"
    }
}