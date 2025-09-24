//
//  MediumTableViewCell.swift
//  CogniQuest
//
//  Created by Gaurav Ganju on 17/01/24.
//

import SwiftUI

struct MediumTableViewCell: View {
    var body: some View {
        HStack {
            Image(systemName: "dial.medium.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(Color("AppYellow"))
            VStack(alignment: .leading) {
                Text("Medium")
                    .font(.custom("NotoSans-SemiBold", size: 17))
                Text("Word Quiz")
                    .font(.custom("NotoSans-Regular", size: 15))
                    .foregroundStyle(Color("AppGray").opacity(0.6))
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(Color("AppGray").opacity(0.3))
        }
        .padding(EdgeInsets(top: 0, leading: 24, bottom: 0, trailing: 8))
        .frame(width: getWidth() - 32)
    }
}

#Preview {
    MediumTableViewCell()
}
