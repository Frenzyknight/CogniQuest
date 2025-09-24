//
//  HardTableViewCell.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 17/01/24.
//

import SwiftUI

struct HardTableViewCell: View {
    var body: some View {
        HStack {
            Image(systemName: "dial.high.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(Color("AppRed"))
            VStack(alignment: .leading) {
                Text("Hard")
                    .font(.custom("NotoSans-SemiBold", size: 17))
                Text("Object Quiz")
                    .font(.custom("NotoSans-Regular", size: 15))
                    .foregroundStyle(Color("AppGray").opacity(0.6))
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(Color("AppGray").opacity(0.3))
        }
        .padding(EdgeInsets(top: 0, leading: 24, bottom: 8, trailing: 8))
        .frame(width: getWidth() - 32)
    }
}

#Preview {
    HardTableViewCell()
}
