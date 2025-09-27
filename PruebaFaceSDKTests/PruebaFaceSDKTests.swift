//
//  PruebaFaceSDKTests.swift
//  PruebaFaceSDKTests
//
//  Created by Cristian Garcia on 27/9/25.
//

import Testing
@testable import PruebaFaceSDK
internal import Photos
import UIKit
import FaceSDK

struct PruebaFaceSDKTests {
    
    @Test("Cuando el permiso está autorizado, se llama a selectImageFromGallery y no aparece alerta")
       func testPhotoPermissionAuthorized() {
           let mockService = MockPermissionService()
           mockService.mockStatus = .authorized

           let viewModel = FaceComparisonViewModel(permissionService: mockService)
           viewModel.checkPhotoLibraryPermission()
      
           //si no presenta la alerta es porque ha pasado por el authored
           #expect(viewModel.showingImagePicker == true)
           #expect(viewModel.alertData.isPresented == false)
       }
    
    @Test("Cuando el permiso no está autorizado, se llama a selectImageFromGallery y debe aparecer alerta")
       func testPhotoPermissionNoAuthorized() {
           let mockService = MockPermissionService()
           mockService.mockStatus = .denied

           let viewModel = FaceComparisonViewModel(permissionService: mockService)
           viewModel.checkPhotoLibraryPermission()
           
           //si presenta la alerta es porque no ha pasado por el authored
           #expect(viewModel.showingImagePicker == false)
           #expect(viewModel.alertData.isPresented == true)
       }
    
    @Test("Permiso limitado funciona igual que autorizado")
       func testPhotoPermissionLimited() {
           let mockService = MockPermissionService()
           mockService.mockStatus = .limited
           let viewModel = FaceComparisonViewModel(permissionService: mockService)
           viewModel.galleryImage = nil
           viewModel.checkPhotoLibraryPermission()
           #expect(viewModel.showingImagePicker == true)
           #expect(viewModel.alertData.isPresented == false)
       }
    
    @Test("selectFromGallery sin imagen para que muestre el showingImagePicker")
    func selectFromGalleryWithoutImage(){
        let viewModel = FaceComparisonViewModel()
        viewModel.galleryImage = nil
        viewModel.selectImageFromGallery()
        #expect(viewModel.showingImagePicker == true)
    }
    
    @Test("selectFromGallery con imagen para que no muestre el showingImagePicker")
    func selectFromGalleryWithImage(){
        let viewModel = FaceComparisonViewModel()
        viewModel.galleryImage = UIImage()
        viewModel.selectImageFromGallery()
        #expect(viewModel.showingImagePicker == false)
    }
    
    @Test("resetFlow resetea todo el estado")
        func resetFlow(){
            let viewModel = FaceComparisonViewModel()
            viewModel.capturedImage = UIImage()
            viewModel.galleryImage = UIImage()
            viewModel.similarityResult = 0.8
            viewModel.showingImagePicker = true
            viewModel.resetFlow()
            #expect(viewModel.capturedImage == nil)
            #expect(viewModel.galleryImage == nil)
            #expect(viewModel.similarityResult == -1)
            #expect(viewModel.showingImagePicker == false)
    }
}
