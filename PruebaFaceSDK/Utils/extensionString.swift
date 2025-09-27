//
//  extensionString.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//
import Foundation
extension String {
    var localized: String {
        NSLocalizedString(self,tableName: nil, bundle: Bundle.main, value: "",comment: "")
    }
}
