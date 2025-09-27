//
//  ResultCard.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//
import SwiftUI

struct ResultCard: View {
    let similarity: Float
    
    private var percentage: Double {
        Double(similarity * 100)
    }
    
    private var resultColor: Color {
        switch percentage {
        case 95...:
            return .green
        case 50..<95:
            return .orange
        default:
            return .red
        }
    }
    
    private var resultIcon: String {
        switch percentage {
        case 95...:
            return "checkmark.circle.fill"
        case 50..<95:
            return "questionmark.circle.fill"
        default:
            return "xmark.circle.fill"
        }
    }
    
    private var resultText: String {
        switch percentage {
        case 95...:
            return "Misma Persona"
        case 50..<95:
            return "Cierto Parecido"
        default:
            return "Diferentes Personas"
        }
    }
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Image(systemName: resultIcon)
                    .font(.title2)
                    .foregroundColor(resultColor)
                
                Text(resultText)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(resultColor)
            }
            
            // Percentage Display
            VStack(spacing: 8) {
                Text(String(format: "%.1f%%", percentage))
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(resultColor)
                
                Text("de similitud")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            // Progress Bar
            ProgressView(value: percentage / 100)
                .progressViewStyle(LinearProgressViewStyle(tint: resultColor))
                .scaleEffect(x: 1, y: 3, anchor: .center)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(resultColor.opacity(0.3), lineWidth: 2)
        )
        .animation(.spring(), value: similarity)
    }
}
