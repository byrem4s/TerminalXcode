import Foundation

protocol DataProvider {
    func obtenerDatos(completion: @escaping (ParametrosMotor?) -> Void)
}