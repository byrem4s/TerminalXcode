// ALARMSVIEW.SWIFT

import SwiftUI

struct AlarmsView: View {
        
    @ObservedObject var vm: AlarmViewModel
    
    @State private var selectedTab: Int = 0
    @State private var selectedAlarmID: UUID? = nil
    @State private var showHelp: Bool = false

    
    var body: some View {
        
        GeometryReader { geo in
            
            let isLandscape = geo.size.width > geo.size.height
            
            if isLandscape {
                landscapeLayout
            } else {
                portraitLayout
            }
        }
        .sheet(isPresented: $showHelp) {
            
            VStack(spacing: 16) {
                
                Text("Section under maintenance")
                    .font(.title2)
                
                Text("This feature will be available soon.")
            }
            .padding()
        }
    }
}

// MARK: - DATA

extension AlarmsView {
    
    var filteredAlarms: [AlarmModel] {
        selectedTab == 0
        ? vm.warnings
        : vm.faults
    }
    
    var activeCount: Int {
        vm.activeCount
    }
}

// MARK: - PORTRAIT

extension AlarmsView {
    
    var portraitLayout: some View {
        
        VStack(spacing: 14) {
            
            ActiveWarningsCard(count: activeCount)
            
            tabSection
            
            alarmsList
            
            bottomActions
        }
        .padding(.horizontal, 16)
        .padding(.top, 10)
        .padding(.bottom, 80)
        .background(Color(red: 0.94, green: 0.94, blue: 0.94))
    }
}

// MARK: - LANDSCAPE

extension AlarmsView {
    
    var landscapeLayout: some View {
        
        HStack(spacing: 16) {
            
            VStack(spacing: 14) {
                
                ActiveWarningsCard(count: activeCount)
                    .frame(width: 190)
                
                tabSection
                
                Spacer()
                
                bottomActions
            }
            .frame(width: 210)
            
            alarmsList
        }
        .padding(.leading, 78) // 🔥 espacio navigator
        .padding(.trailing, 16)
        .padding(.vertical, 16)
        .background(Color(red: 0.94, green: 0.94, blue: 0.94))
    }
}

// MARK: - LIST

extension AlarmsView {
    
    var alarmsList: some View {
        
        ScrollView {
            
            LazyVStack(spacing: 10) {
                
                ForEach(filteredAlarms) { alarm in
                    alarmRow(alarm)
                }
            }
            .padding(.vertical, 4)
        }
    }
}

// MARK: - ROW

extension AlarmsView {
    
    func alarmRow(_ alarm: AlarmModel) -> some View {
        
        let isSelected = selectedAlarmID == alarm.id
        
        return SwipeableRow(
            onDelete: {
                if selectedTab == 0 {
                    vm.clearWarnings()
                } else {
                    vm.clearFaults()
                }
            },
            onHelp: {
                showHelp = true
            }
        ) {
            
            HStack(spacing: 8) {
                
                Rectangle()
                    .fill(alarm.severity == .fault ? Color.red : Color.orange
)
                    .frame(width: 4)
                
                VStack(alignment: .leading, spacing: 6) {
                    
                    HStack {
                        
                        Image(systemName: "exclamationmark.triangle")
                            .foregroundColor(alarm.severity == .fault ? .red : .orange)
                        
                        Text(alarm.title)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.black)
                    }
                    
                    HStack {
                        
                        VStack(alignment: .leading) {
                            
                            Text("Code")
                                .font(.system(size: 10))
                                .foregroundColor(.gray)
                            
                            Text(alarm.code)
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundColor(.black.opacity(0.8))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            
                            Text("Timestamp")
                                .font(.system(size: 10))
                                .foregroundColor(.gray)
                            
                            Text(formatDate(alarm.timestamp))
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundColor(.black.opacity(0.8))
                        }
                    }
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        isSelected
                        ? Color.gray.opacity(0.12)
                        : Color.white
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(
                        isSelected
                        ? Color.orange.opacity(0.5)
                        : Color.clear,
                        lineWidth: 2
                    )
            )
            .onTapGesture {
                
                selectedAlarmID =
                selectedAlarmID == alarm.id
                ? nil
                : alarm.id
            }
        }
    }
}

// MARK: - ACTIONS

extension AlarmsView {
    
    var bottomActions: some View {
        
        let hasSelection = selectedAlarmID != nil
        
        return VStack(spacing: 8) {
            
            HStack(spacing: 8) {
                
                Button {
                    
                    if hasSelection {
                        showHelp = true
                    }
                    
                } label: {
                    
                    Text("Alarm Help")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(
                                    Color.gray.opacity(
                                        hasSelection ? 0.20 : 0.08
                                    )
                                )
                        )
                }
                
                Button {
                    
                    if let id = selectedAlarmID,
                       let alarm = vm.alarms.first(where: { $0.id == id }) {
                        if selectedTab == 0 {
                            vm.clearWarnings()
                        } else {
                            vm.clearFaults()
                        }
                    }
                    
                } label: {
                    
                    Text("Clear Queue")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(
                                    Color.gray.opacity(
                                        hasSelection ? 0.20 : 0.08
                                    )
                                )
                        )
                }
            }
            
            Button(action: {}) {
                
                Text("Acknowledge Alarms")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [.orange, .yellow],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                    )
            }
        }
    }
}

// MARK: - TABS

extension AlarmsView {
    
    var tabSection: some View {
        
        HStack {
            
            Button {
                
                selectedTab = 0
                selectedAlarmID = nil
                
            } label: {
                
                tabItem(
                    title: "Warnings",
                    count: vm.warnings.count,
                    isActive: selectedTab == 0
                )
            }
            
            Spacer()
            
            Button {
                
                selectedTab = 1
                selectedAlarmID = nil
                
            } label: {
                
                tabItem(
                    title: "Faults",
                    count: vm.faults.count,
                    isActive: selectedTab == 1
                )
            }
        }
    }
    
    func tabItem(
        title: String,
        count: Int,
        isActive: Bool
    ) -> some View {
        
        VStack(spacing: 6) {
            
            Text("\(title) (\(count))")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(isActive ? .blue : .gray)
            
            Rectangle()
                .fill(isActive ? Color.blue : Color.clear)
                .frame(height: 2)
        }
    }
}

// MARK: - DELETE

extension AlarmsView {
    
    func deleteAlarm(_ alarm: AlarmModel) {

        vm.clearAlarm(alarm)

        selectedAlarmID = nil
    }
}

// MARK: - SWIPE

struct SwipeableRow<Content: View>: View {
    
    let onDelete: () -> Void
    let onHelp: () -> Void
    let content: Content
    
    @State private var offset: CGFloat = 0
    
    private let triggerThreshold: CGFloat = 150
    
    init(
        onDelete: @escaping () -> Void,
        onHelp: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.onDelete = onDelete
        self.onHelp = onHelp
        self.content = content()
    }
    
    var body: some View {
        
        content
            .offset(x: offset)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        offset = value.translation.width
                    }
                    .onEnded { _ in
                        
                        withAnimation(.spring()) {
                            
                            if offset < -triggerThreshold {
                                onDelete()
                            }
                            
                            if offset > triggerThreshold {
                                onHelp()
                            }
                            
                            offset = 0
                        }
                    }
            )
    }
}

func formatDate(_ date: Date) -> String {
    
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
    
    return formatter.string(from: date)
}

