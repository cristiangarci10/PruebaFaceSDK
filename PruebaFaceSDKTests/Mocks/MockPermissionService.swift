//
//  MockPermissionService.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 27/9/25.
//
internal import Photos
@testable import PruebaFaceSDK

final class MockPermissionService: PermissionServiceProtocol {
    
    var mockStatus: PHAuthorizationStatus = .authorized
    
    func requestPhotoLibraryPermission(completion: @escaping (PHAuthorizationStatus) -> Void) {
        completion(mockStatus)
    }
}
