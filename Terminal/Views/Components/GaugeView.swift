import SwiftUI

struct GaugeView: View {
    var value: Double
    var maxValue: Double
    var title: String
    var unit: String
    
    // Cálculos de lógica
    private var percentage: Double {
        min(max(value / maxValue, 0), 1)
    }
    
    private var needleAngle: Double {
        (percentage * 180) - 90
    }

    var body: some View {
        GeometryReader { geo in
            
            let baseSize: CGFloat = 180 // tu tamaño original
            let scale = geo.size.width / baseSize
            
            VStack(spacing: 10) {
                
                Text(title)
                    .font(.system(size: 22, weight: .bold, design: .serif))
                    .foregroundColor(Color(white: 0.2))

                ZStack {
                    // TODO tu contenido SIN CAMBIOS
                    // (no toques nada de acá abajo)
                    
                    Circle()
                        .fill(LinearGradient(colors: [Color(white: 0.9), Color(white: 0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 170, height: 170)
                        .shadow(color: .black.opacity(0.4), radius: 6, x: 3, y: 3)
                    
                    Circle()
                        .stroke(Color.black.opacity(0.8), lineWidth: 1.5)
                        .frame(width: 152, height: 152)

                    Circle()
                        .fill(Color(red: 0.96, green: 0.96, blue: 0.92))
                        .frame(width: 150, height: 150)

                    GaugeArc()
                        .stroke(
                            AngularGradient(
                                gradient: Gradient(colors: [.green, .yellow, .red]),
                                center: .center,
                                startAngle: .degrees(180),
                                endAngle: .degrees(360)
                            ),
                            style: StrokeStyle(lineWidth: 12, lineCap: .butt, dash: [4, 1.5])
                        )
                        .frame(width: 125, height: 125)

                    ForEach(0..<11) { i in
                        Rectangle()
                            .fill(Color.black.opacity(0.7))
                            .frame(width: i % 5 == 0 ? 3 : 1.5, height: i % 5 == 0 ? 10 : 6)
                            .offset(y: -60)
                            .rotationEffect(.degrees(Double(i) * 18 - 90))
                    }

                    VStack(spacing: 0) {
                        Text("\(Int(percentage * 100))%")
                            .font(.system(size: 24, weight: .bold, design: .serif))
                        Text("PERCENT")
                            .font(.system(size: 8, weight: .black))
                            .opacity(0.5)
                    }
                    .offset(y: 25)

                    VStack {
                        Spacer(minLength: 115)
                        ZStack {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color(white: 0.85))
                            
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color(red: 0.82, green: 0.82, blue: 0.75))
                                .padding(1.5)

                            HStack(alignment: .lastTextBaseline, spacing: 4) {
                                Text(formatValue(value))
                                    .font(.system(size: 20, weight: .bold, design: .monospaced))
                                Text(unit)
                                    .font(.system(size: 11, weight: .bold))
                            }
                        }
                        .frame(width: 110, height: 38)
                    }

                    ZStack {
                        Rectangle()
                            .fill(Color.red)
                            .frame(width: 3, height: 65)
                            .offset(y: -32)
                        
                        Circle()
                            .fill(Color.brown)
                            .frame(width: 20, height: 20)
                        
                        Circle()
                            .fill(Color.black)
                            .frame(width: 6, height: 6)
                    }
                    .rotationEffect(.degrees(needleAngle))
                    .animation(.spring(response: 0.5, dampingFraction: 0.7), value: needleAngle)
                }
                .scaleEffect(scale) // 🔥 LA CLAVE
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .aspectRatio(1, contentMode: .fit)
    }

    // Formateador para K (miles)
    func formatValue(_ val: Double) -> String {
        if val >= 1000 {
            return String(format: "%.1f", val/1000) + "k"
        }
        return "\(Int(val))"
    }
}

// --- FORMA DEL ARCO (Esto resuelve tu error) ---
struct GaugeArc: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addArc(center: CGPoint(x: rect.midX, y: rect.midY),
                    radius: rect.width / 2,
                    startAngle: .degrees(180),
                    endAngle: .degrees(0),
                    clockwise: false)
        return path
    }
}

// --- PREVIEW PARA PRUEBAS ---
struct GaugeView_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color(white: 0.85).ignoresSafeArea() // Fondo similar a la imagen
            HStack {
                GaugeView(value: 312, maxValue: 2000, title: "Speed", unit: "RPM")
                GaugeView(value: 920, maxValue: 1000, title: "Current", unit: "A")
            }
        }
    }
}