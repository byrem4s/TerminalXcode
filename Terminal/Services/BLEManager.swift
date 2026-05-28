import Foundation
import CoreBluetooth

class BLEManager: NSObject, ObservableObject {
    
    private var centralManager: CBCentralManager!
    private var peripheral: CBPeripheral?
    
    private let serviceUUID = CBUUID(string: "91bad492-b950-4226-aa2b-4ede9fa42f59")
    private let txUUID = CBUUID(string: "7bb1b2cf-7a8d-4f3e-8c9b-5b7a6d4e3f21")
    private let rxUUID = CBUUID(string: "ca73b3ba-39f6-4ab3-91ae-186dc9577d99")
    
    private var txCharacteristic: CBCharacteristic?
    private var rxCharacteristic: CBCharacteristic?
    
    private var tlvBuffer = Data()
    
    private var correlationCounter: Int = 1
    private var pendingRequests: [String: (path: String, timestamp: TimeInterval)] = [:]
    
    // 🔥 CALLBACK HACIA AFUERA
    var onDataReceived: ((ParametrosMotor) -> Void)?
    
    override init() {
        super.init()
        centralManager = CBCentralManager(delegate: self, queue: nil)
    }
}

// MARK: - Central Delegate

extension BLEManager: CBCentralManagerDelegate {
    
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn {
            print("BLE ON → scanning...")
            centralManager.scanForPeripherals(withServices: [serviceUUID])
        } else {
            print("BLE not available")
        }
    }
    
    func centralManager(_ central: CBCentralManager,
                        didDiscover peripheral: CBPeripheral,
                        advertisementData: [String : Any],
                        rssi RSSI: NSNumber) {
        
        print("Device found: \(peripheral.name ?? "Unknown")")
        
        self.peripheral = peripheral
        self.peripheral?.delegate = self
        
        centralManager.stopScan()
        centralManager.connect(peripheral)
    }
    
    func centralManager(_ central: CBCentralManager,
                        didConnect peripheral: CBPeripheral) {
        
        print("Connected!")
        peripheral.discoverServices([serviceUUID])
    }
}

// MARK: - Peripheral Delegate

extension BLEManager: CBPeripheralDelegate {
    
    func peripheral(_ peripheral: CBPeripheral,
                    didDiscoverServices error: Error?) {
        
        guard let services = peripheral.services else { return }
        
        for service in services {
            print("Service: \(service.uuid)")
            peripheral.discoverCharacteristics(nil, for: service)
        }
    }
    
    func peripheral(_ peripheral: CBPeripheral,
                    didDiscoverCharacteristicsFor service: CBService,
                    error: Error?) {
        
        guard let characteristics = service.characteristics else { return }
        
        for char in characteristics {
            
            print("Characteristic: \(char.uuid)")
            
            if char.uuid == txUUID {
                txCharacteristic = char
                peripheral.setNotifyValue(true, for: char)
                print("Subscribed to TX")
            }
            
            if char.uuid == rxUUID {
                rxCharacteristic = char
            }
        }
        
        startPolling()
    }
    
    func peripheral(_ peripheral: CBPeripheral,
                    didUpdateValueFor characteristic: CBCharacteristic,
                    error: Error?) {
        
        guard let data = characteristic.value else { return }
        
        print("Raw data:", data as NSData)
        
        tlvBuffer.append(data)
        processTLVBuffer()
    }
}

// MARK: - TLV + JSON

extension BLEManager {
    
    func processTLVBuffer() {
        
        let maxPayload = 2048
        
        while true {
            
            if tlvBuffer.count < 5 { return }
            
            let tag = tlvBuffer[0]
            
            let lengthData = tlvBuffer.subdata(in: 1..<5)
            let length = lengthData.withUnsafeBytes {
                $0.load(as: UInt32.self).bigEndian
            }
            
            if length > maxPayload {
                print("Payload too large")
                tlvBuffer.removeAll()
                return
            }
            
            let total = 5 + Int(length)
            
            if tlvBuffer.count < total { return }
            
            let value = tlvBuffer.subdata(in: 5..<total)
            tlvBuffer.removeSubrange(0..<total)
            
            if tag != 0 {
                print("Unknown tag")
                continue
            }
            
            decodeJSON(value)
        }
    }
    
    func decodeJSON(_ data: Data) {
        do {
            let json = try JSONSerialization.jsonObject(with: data)
            
            if let dict = json as? [String: Any] {
                handleResponse(dict)
            }
            
        } catch {
            print("JSON error")
        }
    }
    
    func handleResponse(_ response: [String: Any]) {
        
        guard let cid = response["correlation_id"] as? String else { return }
        guard let request = pendingRequests.removeValue(forKey: cid) else { return }
        
        let latency = Date().timeIntervalSince1970 - request.timestamp
        print("Latency:", latency)
        
        if let status = response["status"] as? Int, status == 2 {
            
            if let data = response["response"] as? [String: Any] {
                
                if let velocidad = data["velocidad"] as? Double,
                   let corriente = data["corriente"] as? Double,
                   let voltaje = data["voltaje"] as? Double,
                   let power = data["power"] as? Double,
                   let estado = data["estado"] as? String {
                    
                    do {
                        let parametros = try ParametrosMotor(
                            velocidad: velocidad,
                            corriente: corriente,
                            voltaje: voltaje,
                            power: power,
                            estado: estado
                        )
                        
                        onDataReceived?(parametros)
                        
                    } catch {
                        print("Model error:", error)
                    }
                }
            }
        }
    }
}

// MARK: - SEND + POLLING

extension BLEManager {
    
    func sendTLV(_ data: Data) {
        guard let peripheral = peripheral,
              let rxChar = rxCharacteristic else { return }
        
        peripheral.writeValue(data, for: rxChar, type: .withResponse)
    }
    
    func buildRequest(path: String, request: [String: Any]) -> Data {
        
        let cid = String(correlationCounter)
        correlationCounter += 1
        
        let payload: [String: Any] = [
            "correlation_id": cid,
            "path": path,
            "request": request
        ]
        
        let jsonData = try! JSONSerialization.data(withJSONObject: payload)
        
        var tlv = Data()
        tlv.append(0)
        
        var length = UInt32(jsonData.count).bigEndian
        tlv.append(Data(bytes: &length, count: 4))
        tlv.append(jsonData)
        
        pendingRequests[cid] = (path, Date().timeIntervalSince1970)
        
        return tlv
    }
    
    func startPolling() {
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
            
            let request = self.buildRequest(
                path: "com.example.VFD.GetDatapoints",
                request: [:]
            )
            
            self.sendTLV(request)
        }
    }
}