import SwiftUI

struct ContentView: View {

    // MARK: - Navigation

    @State private var selectedTab: Int = 0

    // MARK: - Core

    @StateObject private var bleManager: BLEManager
    @StateObject private var motorVM: MotorViewModel
    @StateObject private var alarmVM: AlarmViewModel

    // MARK: - Init

    init() {

        let ble = BLEManager()

        let modbusProvider = ModbusProvider(
            bleManager: ble
        )

        let alarmProvider = AlarmProvider(
            bleManager: ble
        )

        let motorVM = MotorViewModel(
            provider: modbusProvider
        )

        let alarmVM = AlarmViewModel(
            provider: alarmProvider
        )

        _bleManager = StateObject(
            wrappedValue: ble
        )

        _motorVM = StateObject(
            wrappedValue: motorVM
        )

        _alarmVM = StateObject(
            wrappedValue: alarmVM
        )
    }

    // MARK: - Body

    var body: some View {

        GeometryReader { geo in

            let isLandscape =
            geo.size.width > geo.size.height

            ZStack {

                // MARK: - Content

                contentView

                // MARK: - Navigator

                if isLandscape {

                    HStack {

                        SideNavigator(
                            selectedTab: $selectedTab,
                            activeAlarmsCount: .constant(activeAlarmsCount)
                        )
                        .padding(.leading, -2)

                        Spacer()
                    }

                } else {

                    VStack {

                        Spacer()

                        BottomNavigator(
                            selectedTab: $selectedTab,
                            activeAlarmsCount: .constant(activeAlarmsCount)
                        )
                    }
                }
            }
        }
    }
}

// MARK: - Content

extension ContentView {

    @ViewBuilder
    var contentView: some View {

        switch selectedTab {

        case 0:

            HomeView(
                vm: motorVM,
                selectedTab: $selectedTab
            )

        case 2:

            AlarmsView(
                vm: alarmVM
            )

        default:

            HomeView(
                vm: motorVM,
                selectedTab: $selectedTab
            )
        }
    }
}

// MARK: - Helpers

extension ContentView {

    var activeAlarmsCount: Int {

        alarmVM.alarms.filter {
            $0.isActive
        }.count
    }
}
