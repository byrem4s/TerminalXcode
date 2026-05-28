import SwiftUI

struct IndustrialGaugeView: View {
    
    var value: Double
    var maxValue: Double
    var title: String
    var unit: String
    var isPortrait: Bool = false

    func formatValue(_ val: Double) -> String {
        if val >= 1000 {
            return String(format: "%.1fK", val / 1000)
        }
        return "\(Int(val))"
    }
    
    var body: some View {
        VStack(spacing: 6) {
            
            Text(title)
                .font(.system(size: isPortrait ? 20 : 14, weight: .bold))
                .foregroundColor(.black)
            
            gaugeContent
                .aspectRatio(1, contentMode: .fit)
        }
    }
    
    var gaugeContent: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)
            
            let startAngle = 150.0
            let sweep = 240.0
            let endAngle = startAngle + sweep
            let totalTicks = 50
            
            ZStack {
                
                // --- BACKGROUND ---
                Circle()
                    .fill(Color(white: 0.95))
                
                // --- BEZEL PRO ---
                ZStack {
                    
                    // Borde exterior oscuro
                    Circle()
                        .stroke(Color.black.opacity(0.6), lineWidth: size * 0.015)
                    
                    // Anillo metálico
                    Circle()
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color(white: 0.95),
                                    Color(white: 0.75),
                                    Color(white: 0.55),
                                    Color(white: 0.85)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: size * 0.035
                        )
                    
                    // Sombra interna (profundidad)
                    Circle()
                        .stroke(Color.black.opacity(0.2), lineWidth: size * 0.01)
                        .blur(radius: 2)
                }
                
                // 🔥 COLOR ARC (CORREGIDO PARA ESTAR BAJO LOS TICKS)
                Circle()
                    .trim(from: 0, to: sweep / 360) 
                    .stroke(
                        AngularGradient(
                            gradient: Gradient(colors: [.green, .yellow, .orange, .red]),
                            center: .center,
                            startAngle: .degrees(0),
                            endAngle: .degrees(sweep)
                        ),
                        style: StrokeStyle(lineWidth: size * 0.09, lineCap: .butt) // Un poco más grueso
                    )
                    .rotationEffect(.degrees(startAngle))
                    .padding(size * 0.05) // 🔥 REDUCIDO: Ahora el arco es más grande y toca los ticks
                    
                // --- TICKS (DIBUJADOS DESPUÉS PARA QUE QUEDEN ENCIMA) ---
                ForEach(0...totalTicks, id: \.self) { i in
                    let angle = startAngle + (Double(i) / Double(totalTicks)) * sweep
                    let isMajor = i % 5 == 0
                    
                    Rectangle()
                        .fill(Color.black)
                        .frame(
                            width: isMajor ? size * 0.012 : size * 0.006,
                            height: isMajor ? size * 0.08 : size * 0.04
                        )
                        .offset(y: -size * 0.44) // 🔥 AJUSTADO para que toquen el arco de color
                        .rotationEffect(.degrees(angle + 90))
                }

                // --- LABELS ---
                ForEach(0...10, id: \.self) { i in
                    
                    let labelValue = i * 10
                    let angle = startAngle + (Double(i * 5) / Double(totalTicks)) * sweep
                    
                    Text("\(labelValue)")
                        .font(.system(size: size * 0.055, weight: .medium))
                        .foregroundColor(.black)
                        .offset(y: -size * 0.36) // mismo concepto que ticks
                        .rotationEffect(.degrees(angle + 90)) // 🔥 MISMA BASE QUE LOS TICKS
                }

                // --- NEEDLE PRO ---
                Group {
                    let clamped = min(max(value / maxValue, 0), 1)
                    let angle = startAngle + clamped * sweep
                    
                    ZStack {
                        
                        // --- SOMBRA DE AGUJA ---
                        Rectangle()
                            .fill(Color.black.opacity(0.25))
                            .frame(width: size * 0.018, height: size * 0.34)
                            .offset(x: 1.5, y: -size * 0.17)
                        
                        // --- AGUJA PRINCIPAL ---
                        Rectangle()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(red: 0.8, green: 0, blue: 0),
                                        Color.red,
                                        Color(red: 0.5, green: 0, blue: 0)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: size * 0.014, height: size * 0.34)
                            .offset(y: -size * 0.17)
                        
                        // --- PUNTA MÁS FINA ---
                        Rectangle()
                            .fill(Color.red)
                            .frame(width: size * 0.006, height: size * 0.10)
                            .offset(y: -size * 0.30)
                        
                        // --- CENTRO METÁLICO (EXTERIOR) ---
                        Circle()
                            .fill(
                                RadialGradient(
                                    colors: [
                                        Color(white: 0.9),
                                        Color(white: 0.4)
                                    ],
                                    center: .center,
                                    startRadius: 1,
                                    endRadius: size * 0.04
                                )
                            )
                            .frame(width: size * 0.08)
                        
                        // --- CENTRO INTERNO ---
                        Circle()
                            .fill(Color.black)
                            .frame(width: size * 0.03)
                    }
                    
                    .rotationEffect(.degrees(angle + 90))
                    .animation(.easeInOut(duration: 0.25), value: value)
                }

                // --- DIGITAL DISPLAY (CORREGIDO) ---
                let displayValue = formatValue(value)

                HStack(alignment: .lastTextBaseline, spacing: 6) {
                    
                    Text(displayValue)
                        .font(.system(size: size * 0.12, weight: .bold, design: .monospaced)) // 🔥 más grande
                        .foregroundColor(.black)
                        .tracking(1)
                    
                    Text(unit)
                        .font(.system(size: size * 0.055, weight: .bold))
                        .foregroundColor(.black.opacity(0.7))
                }
                .position(
                    x: size / 2,
                    y: size * 0.84 // 🔥 posición real dentro del gauge
                )

            }

            .frame(width: size, height: size)
            .position(x: geo.size.width / 2, y: geo.size.height / 2)

        }
    }
}

// --- ARC SHAPE (LO DEJAMOS POR SI LO USÁS DESPUÉS) ---
struct ArcShape: Shape {
    
    var startAngle: Double
    var endAngle: Double
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: rect.width / 2,
            startAngle: .degrees(startAngle),
            endAngle: .degrees(endAngle),
            clockwise: true
        )
        
        return path
    }
}