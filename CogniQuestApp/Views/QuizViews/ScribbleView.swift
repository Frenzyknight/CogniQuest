//
//  ScribbleView.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 27/01/24.
//

import SwiftUI

struct ScribbleView: View {
    @State var lines: [Line]
    var body: some View {
        ZStack {
            Canvas { ctx, size in
                for line in lines {
                    var path = Path()
                    path.addLines(line.points)
                    ctx.stroke(path, with: .color(Color.black), style: StrokeStyle(lineWidth: 5, lineCap: .round, lineJoin: .round))
                }
            }
                .gesture(
                    DragGesture(minimumDistance: 0, coordinateSpace: .local)
                        .onChanged({value in
                            let position = value.location
                            if value.translation == .zero {
                                lines.append(Line(points: [position], color: Color.black))
                            } else {
                                guard let lastIdx = lines.indices.last else {
                                    return
                                }
                                lines[lastIdx].points.append(position)
                            }
                        })
                )
        }
        .frame(width: getWidth() - 32, height: 275)
        .background(Color.white)
    }
}

#Preview {
    ScribbleView(lines: [])
}
