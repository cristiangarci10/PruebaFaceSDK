//
//  AlertData.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//

enum AlertType {
    case permisoDenegado
    case error
}

struct AlertData {
    var title: String
    var message: String
    var type: AlertType
    var isPresented: Bool
}
