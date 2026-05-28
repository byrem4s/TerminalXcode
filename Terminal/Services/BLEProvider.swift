class BLEProvider: DataProvider {
    
    private let bleManager = BLEManager()
    private var latestData: ParametrosMotor?
    
    init() {
        bleManager.onDataReceived = { [weak self] data in
            self?.latestData = data
        }
    }
    
    func obtenerDatos(completion: @escaping (ParametrosMotor?) -> Void) {
        completion(latestData)
    }
}