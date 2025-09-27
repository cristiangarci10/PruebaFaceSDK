//
//  MainVM.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 26/9/25.
//
import SwiftUI
import Photos
import FaceSDK
import CoreLocation

class FaceComparisonViewModel: ObservableObject {
    
    // MARK: - UI State
    @Published var capturedImage: UIImage?
    @Published var galleryImage: UIImage?
    @Published var similarityResult: Float = -1
    @Published var showingImagePicker = false
    @Published var alertData = AlertData(title: "Error", message: "", type: .error, isPresented: false)
    @Published var isLoading = false
    
    private var finishCicle = false
    private let permissionService: PermissionServiceProtocol
    
    var canCompare: Bool {
        capturedImage != nil && galleryImage != nil && !finishCicle
    }
    
    init(permissionService: PermissionServiceProtocol = PermissionService()) {
        self.permissionService = permissionService
        inicializateService()
        
    }

    // MARK: - Captura de cara
    func captureFace() {
        guard capturedImage == nil else { return }

        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first,
              let rootViewController = window.rootViewController else { return }
    
        FaceSDKManager.shared.captureFace(from: rootViewController) { [weak self] result in
            switch result {
            case .success(let image):
                self?.capturedImage = image
            case .failure(let error):
                if !error.localizedDescription.contains("Cancelled") {
                    self?.showAlert(message: error.localizedDescription)
                }
            }
        }
    }

    // MARK: - Comparación de caras
    func compareFaces() {
        isLoading = true
        finishCicle = true
        guard let img1 = capturedImage, let img2 = galleryImage else { return }

        let request = MatchFacesRequest(images: [
            MatchFacesImage(image: img1, imageType: .live),
            MatchFacesImage(image: img2, imageType: .external)
        ])
        
        FaceSDKManager.shared.matchFaces(request: request) { [weak self] result in
            switch result {
            case .success(let similarity):
                self?.similarityResult = similarity
            case .failure(let error):
                self?.showAlert(message: error.localizedDescription)
            }
            self?.deinitialize()
            self?.isLoading = false
        }
    }

    // MARK: - Galería
    func selectImageFromGallery() {
        guard galleryImage == nil else { return }
        showingImagePicker = true
    }

    func checkPhotoLibraryPermission() {
        permissionService.requestPhotoLibraryPermission { [weak self] status in
            if status == .authorized || status == .limited {
                self?.selectImageFromGallery()
            } else {
                self?.showAlert(
                    title: "FaceView.permission".localized,
                    message: "FaceView.permissionDetail".localized,
                    type: .permisoDenegado
                )
            }
        }
    }

    // MARK: - Helpers
    func resetFlow() {
        inicializateService()
        capturedImage = nil
        galleryImage = nil
        similarityResult = -1
        showingImagePicker = false
        finishCicle = false
    }

    private func showAlert(title: String = "Error", message: String, type: AlertType = .error) {
        alertData.title = title
        alertData.message = message
        alertData.type = type
        alertData.isPresented = true
    }
}


extension FaceComparisonViewModel : FaceSDKManagerProtocol {
    
    func inicializateService() {
        FaceSDKManager.shared.inicializateService()
    }
    
    func deinitialize() {
        FaceSDKManager.shared.deinitialize()
    }
    
}
