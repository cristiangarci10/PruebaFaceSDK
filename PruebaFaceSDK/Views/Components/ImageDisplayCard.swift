//
//  ImageDisplayCard.swift.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//
import SwiftUI

struct ImageDisplayCard: View {
    let image: UIImage?
    let placeholder: String
    let placeholderText: String
    let size: CGSize
    
    var body: some View {
        Group {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: size.width, height: size.height)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.gray.opacity(0.1), Color.gray.opacity(0.3)]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: size.width, height: size.height)
                    .overlay {
                        VStack(spacing: 8) {
                            Image(systemName: placeholder)
                                .font(.system(size: 28))
                                .foregroundColor(.gray)
                            
                            Text(placeholderText)
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.gray)
                        }
                    }
            }
        }
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
