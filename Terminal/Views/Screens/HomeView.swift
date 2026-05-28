import SwiftUI

struct HomeView: View {
    
    @StateObject var vm = MotorViewModel(provider: FakeProvider())
    // @StateObject var vm = MotorViewModel(provider: BLEProvider()) //esto lo uso cuando quiera BLE
    @StateObject var ble = BLEManager()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                Text("Motor Dashboard")
                    .font(.largeTitle)
                    .bold()
                
                // 🔥 SCROLL HORIZONTAL SOLO PARA GAUGES
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 25) {
                        
                        GaugeView(
                            value: Double(vm.velocidad) ?? 0,
                            maxValue: 2000,
                            title: "Velocidad",
                            unit: "RPM"
                        )
                        
                        GaugeView(
                            value: Double(vm.corriente) ?? 0,
                            maxValue: 100,
                            title: "Corriente",
                            unit: "A"
                        )
                        
                        GaugeView(
                            value: Double(vm.voltaje) ?? 0,
                            maxValue: 500,
                            title: "Voltaje",
                            unit: "V"
                        )
                        
                        GaugeView(
                            value: Double(vm.power) ?? 0,
                            maxValue: 100,
                            title: "Power",
                            unit: "KW"
                        )
                    }
                    .padding(.horizontal)
                }
                
                // 🔥 TARJETA DE DATOS
                VStack(spacing: 15) {
                    dataRow(title: "Power", value: vm.power)
                    dataRow(title: "Estado", value: vm.estado)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 5)
                
                Spacer()
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .onAppear {
            startLoop()
        }
    }
    
    // 🔁 LOOP (igual que tu polling UI)
    func startLoop() {
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
            vm.refresh {
                // SwiftUI se actualiza solo
            }
        }
    }
    
    // 🔹 COMPONENTE FILA
    func dataRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(.headline)
            Spacer()
            Text(value)
                .font(.body)
        }
    }
}