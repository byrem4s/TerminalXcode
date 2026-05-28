import SwiftUI

struct ParameterGroupList: View {
    
    let groups: [ParameterGroup]
    
    @Binding var selectedGroup: ParameterGroup?
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            ForEach(groups) { group in
                
                Button {
                    selectedGroup = group
                } label: {
                    
                    HStack {
                        
                        Text(group.name)
                            .font(.system(size: 14))
                            .foregroundColor(
                                selectedGroup?.id == group.id
                                ? .blue
                                : .black
                            )
                        
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 14)
                    .background(Color.white)
                }
                
                Divider()
            }
        }
        .background(Color.white)
    }
}
