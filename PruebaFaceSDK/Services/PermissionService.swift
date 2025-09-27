//
//  PermissionViewModel.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//
import Photos
import SwiftUI

protocol PermissionServiceProtocol {
    func requestPhotoLibraryPermission(completion: @escaping (PHAuthorizationStatus) -> Void)
}

final class PermissionService: PermissionServiceProtocol {

    /// Devuelve si el acceso a la galería está autorizado o limitado
    func isPhotoLibraryAuthorized() -> Bool {
        let status = PHPhotoLibrary.authorizationStatus()
        return status == .authorized || status == .limited
    }

    /// Maneja la autorización de la galería
    func requestPhotoLibraryPermission(completion: @escaping (PHAuthorizationStatus) -> Void) {
        PHPhotoLibrary.requestAuthorization { status in
            DispatchQueue.main.async {
                completion(status)
            }
        }
    }
}
