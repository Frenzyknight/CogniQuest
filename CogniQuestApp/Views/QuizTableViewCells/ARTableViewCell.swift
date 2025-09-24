//
//  ARTableViewCell.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 17/01/24.
//

import SwiftUI
import SceneKit

struct ARTableViewCell: View {
    @State var title: String
    @State var description: String
    var body: some View {
        HStack {
            SceneView(scene: SCNScene(named: "\(title).usdz"), options: [.autoenablesDefaultLighting, .allowsCameraControl])
                .frame(width: 50, height: 50)
                .scaledToFit()
                .frame(width: 50, height: 50)
            VStack(alignment: .leading) {
                Text(title)
                    .font(.custom("NotoSans-SemiBold", size: 17))
                Text(description)
                    .font(.custom("NotoSans-Regular", size: 15))
                    .foregroundStyle(Color("AppGray").opacity(0.6))
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(Color("AppGray").opacity(0.3))
        }
        .padding(EdgeInsets(top: 0, leading: 20, bottom: 0, trailing: 8))
        .frame(width: getWidth() - 32)
    }
}

#Preview {
    ARTableViewCell(title: "TOY", description: "Lorem Ipsum")
}
