import SwiftUI

struct ParameterTable: View {
    
    let parameters: [ParameterItem]
    
    var body: some View {
        
        VStack(spacing: 0) {
            
            // HEADER
            HStack(spacing: 0) {
                
                Text("Parameter Name")
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("Value")
                    .frame(width: 70, alignment: .leading)
                
                Text("Units")
                    .frame(width: 50, alignment: .leading)
            }
            .font(.system(size: 13, weight: .semibold))
            .foregroundColor(.black)
            .padding(.horizontal, 10)
            .padding(.vertical, 10)
            .background(Color.white)
            
            Divider()
            
            ScrollView {
                
                VStack(spacing: 0) {
                    
                    ForEach(parameters) { item in
                        
                        HStack(spacing: 0) {
                            
                            Text(item.name)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            Text(item.value)
                                .frame(width: 70, alignment: .leading)
                            
                            Text(item.unit)
                                .frame(width: 50, alignment: .leading)
                        }
                        .font(.system(size: 13))
                        .foregroundColor(.black)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        
                        Divider()
                    }
                }
            }
        }
        .background(Color.white)
    }
}
