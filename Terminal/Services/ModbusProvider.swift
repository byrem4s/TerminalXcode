import Foundation

class ModbusProvider: DataProvider {

    // MARK: - BLE
    private let bleManager: BLEManager
    
    var onParametrosUpdated: ((ParametrosMotor) -> Void)?
    
    func updateFromBLE(_ payload: [String: Any]) {
        
        guard
            let speed = payload["speed"] as? Double,
            let current = payload["current"] as? Double,
            let voltage = payload["voltage"] as? Double,
            let power = payload["power"] as? Double
        else {
            return
        }
        
        let statusWord = UInt16(payload["status_word"] as? Int ?? 0)
        
        let estado = DriveStatus.fromStatusWord(statusWord)
        
        let parametros = ParametrosMotor(
            
            // MARK: - Live
            
            velocidadRPM: speed,
            corrienteAMP: current,
            voltajeV: voltage,
            potenciaKW: power,
            
            // MARK: - Rated
            
            ratedPowerKW: payload["rated_power"] as? Double ?? 5,
            ratedVoltageV: payload["rated_voltage"] as? Double ?? 480,
            ratedCurrentAMP: payload["rated_current"] as? Double ?? 30,
            nominalSpeedRPM: payload["nominal_speed"] as? Double ?? 1800,
            
            // MARK: - Status
            
            statusWord: statusWord,
            estado: estado,
            
            // MARK: - Runtime
            
            runningHours: UInt32(payload["running_hours"] as? Int ?? 0),
            
            // MARK: - Drive
            
            firmwareDrive: payload["firmware_drive"] as? String ?? "--",
            firmwareTerminal: payload["firmware_terminal"] as? String ?? "--",
            driveType: payload["drive_type"] as? String ?? "FC102",
            serialNumber: payload["serial_number"] as? String ?? "--",
            
            // MARK: - Connectivity
            
            bleConnected: true,
            modbusConnected: true,
            scadaConnected: true,
            
            connectivity: ConnectivityState(
                ble: .connected,
                edge: .connected,
                vfd: .connected,
                scada: .connected
            ),
            
            lastUpdate: Date(),
            
            ipAddress: payload["ip_address"] as? String ?? "--"
        )
        
        onParametrosUpdated?(parametros)
    }

    init(bleManager: BLEManager) {

        self.bleManager = bleManager

        configureBLE()
    }

    private func configureBLE() {

        bleManager.onMessageReceived = { [weak self] response in

            self?.updateFromBLE(response)
        }
    }

}