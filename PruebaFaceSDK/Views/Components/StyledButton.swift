//
//  StyledButton.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//
import SwiftUI

struct StyledButton: View {
    let title: String
    let icon: String
    let color: Color
    let isEnabled: Bool
    var isFullWidth: Bool = false
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, isFullWidth ? 32 : 20)
            .padding(.vertical, 14)
            .frame(maxWidth: isFullWidth ? .infinity : nil)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: isEnabled ? [color, color.opacity(0.8)] : [Color.gray, Color.gray.opacity(0.8)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .cornerRadius(12)
            .shadow(color: (isEnabled ? color : Color.gray).opacity(0.3), radius: 4, x: 0, y: 2)
        }
        .disabled(!isEnabled)
        .scaleEffect(isEnabled ? 1.0 : 0.95)
        .opacity(isEnabled ? 1.0 : 0.7)
        .animation(.easeInOut(duration: 0.2), value: isEnabled)
    }
}
