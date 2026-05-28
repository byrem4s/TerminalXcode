import SwiftUI

struct DisplayView: View {
    
    @State private var selectedTab = 1
    @State private var activeAlarmsCount = 1
    
    // 🔥 GROUPS
    @State private var groups: [ParameterGroup] = [
        
        ParameterGroup(
            name: "<All Parameters>",
            parameters: [
                ParameterItem(name: "Motor Speed", value: "1712", unit: "RPM"),
                ParameterItem(name: "Current", value: "1.7", unit: "A"),
                ParameterItem(name: "Voltage", value: "221", unit: "V"),
                ParameterItem(name: "Power", value: "375.7", unit: "kW")
            ]
        ),
        
        ParameterGroup(
            name: "Feedback",
            parameters: [
                ParameterItem(name: "Motor Temp", value: "45", unit: "°C"),
                ParameterItem(name: "Fan Speed", value: "1200", unit: "RPM")
            ]
        ),
        
        ParameterGroup(
            name: "Diagnostics",
            parameters: [
                ParameterItem(name: "Fault Count", value: "2", unit: ""),
                ParameterItem(name: "Warning Count", value: "1", unit: "")
            ]
        ),
        
        ParameterGroup(
            name: "Feature Select",
            parameters: [
                ParameterItem(name: "Auto Restart", value: "Enabled", unit: "")
            ]
        ),
        
        ParameterGroup(
            name: "Motor Model",
            parameters: [
                ParameterItem(name: "Motor Type", value: "AC", unit: "")
            ]
        ),
        
        ParameterGroup(
            name: "Speed Control",
            parameters: [
                ParameterItem(name: "PID", value: "Enabled", unit: "")
            ]
        ),
        
        ParameterGroup(
            name: "Owners",
            parameters: [
                ParameterItem(name: "Owner", value: "Admin", unit: "")
            ]
        ),
        
        ParameterGroup(
            name: "Thermal Protectn",
            parameters: [
                ParameterItem(name: "Thermal Limit", value: "85", unit: "°C")
            ]
        ),
        
        ParameterGroup(
            name: "Heatpipe",
            parameters: [
                ParameterItem(name: "Pipe Temp", value: "34", unit: "°C")
            ]
        )
    ]
    
    @State private var selectedGroup: ParameterGroup?
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            // 🔥 TOP
            VStack(alignment: .leading, spacing: 10) {

                Text("Display")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.black)

                // 🔥 TOOLBAR + LABELS
                HStack(spacing: 10) {

                    VStack(alignment: .leading, spacing: 6) {

                        Text("ReadWrite")
                            .font(.system(size: 14))
                            .foregroundColor(.black)

                        DisplayToolbarButton(
                            icon: "line.3.horizontal.decrease.circle",
                            title: "Filter",
                            isSelected: true,
                            isHelp: false
                        )
                    }

                    VStack(alignment: .leading, spacing: 6) {

                        Text("Monitor")
                            .font(.system(size: 14))
                            .foregroundColor(.black)

                        DisplayToolbarButton(
                            icon: "lock.open",
                            title: "Access",
                            isSelected: true,
                            isHelp: false
                        )
                    }

                    VStack(alignment: .leading, spacing: 6) {

                        Text(" ")
                            .font(.system(size: 14))

                        DisplayToolbarButton(
                            icon: "magnifyingglass",
                            title: "Search",
                            isSelected: false,
                            isHelp: false
                        )
                    }

                    VStack(alignment: .leading, spacing: 6) {

                        Text(" ")
                            .font(.system(size: 14))

                        DisplayToolbarButton(
                            icon: "questionmark.circle",
                            title: "Help",
                            isSelected: false,
                            isHelp: true
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 🔥 FILE SELECTOR
                HStack(spacing: 10) {

                    Text("File:")
                        .font(.system(size: 16))
                        .foregroundColor(.black)

                    HStack {

                        Text("Parameter")
                            .foregroundColor(.black)

                        Spacer()

                        Image(systemName: "chevron.down")
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 12)
                    .frame(width: 240, height: 42)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }
            .padding(.leading, 12)
            .padding(.top, 2)
            
            // 🔥 CENTER
            HStack(spacing: 0) {
                
                ParameterGroupList(
                    groups: groups,
                    selectedGroup: $selectedGroup
                )
                .frame(width: UIScreen.main.bounds.width * 0.28)
                
                Divider()
                
                ParameterTable(
                    parameters: selectedGroup?.parameters ?? []
                )
            }
            .frame(maxHeight: .infinity)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .padding(.horizontal, 14)
            
            
            // 🔥 STATUS
            StatusBanner()

            BottomNavigator(
                selectedTab: $selectedTab,
                activeAlarmsCount: $activeAlarmsCount
            )
            .frame(height: 52)
        }
        .background(
            Color(
                red: 0.94,
                green: 0.94,
                blue: 0.94
            )
            .ignoresSafeArea()
        )
        .onAppear {
            selectedGroup = groups.first
        }
    }
}
