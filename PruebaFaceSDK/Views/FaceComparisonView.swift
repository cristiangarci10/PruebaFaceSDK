//
//  ContentView.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 26/9/25.
//

import SwiftUI
struct FaceComparisonView: View {
    @StateObject private var viewModel = FaceComparisonViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                // Contenido principal
                ScrollView {
                    VStack(spacing: 24) {
                        headerSection
                        
                        imagesSection
                        
                        buttonsSection
                        
                        if viewModel.similarityResult > -1 {
                            resultSection
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                }
                .navigationTitle("FaceView.title".localized)
                .navigationBarTitleDisplayMode(.large)
                .disabled(viewModel.isLoading)
                
                // Loading View
                if viewModel.isLoading {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 16) {
                        ProgressView()
                            .scaleEffect(1.5)
                            .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                        
                        Text("Procesando...")
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    .padding(24)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemBackground))
                            .shadow(radius: 10)
                    )
                    .transition(.scale.combined(with: .opacity))
                }
            }
        }
        .sheet(isPresented: $viewModel.showingImagePicker) {
            ImagePicker(image: $viewModel.galleryImage)
        }
        .alert(viewModel.alertData.title, isPresented: $viewModel.alertData.isPresented) {
            switch viewModel.alertData.type {
               case .permisoDenegado:
                   Button("FaceView.cancel".localized) { }
                   Button("FaceView.settings".localized) {
                       if let url = URL(string: UIApplication.openSettingsURLString) {
                           UIApplication.shared.open(url)
                       }
                   }
               case .error:
                   Button("FaceView.ok".localized) { }
               }
        } message: {
            Text(viewModel.alertData.message)
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.isLoading)
    }
}

extension FaceComparisonView {
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 12) {
            Image(systemName: "person.2.crop.square.stack")
                .font(.system(size: 50))
                .foregroundColor(.blue)
            
            Text("FaceView.compareFace".localized)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            Text("FaceView.take".localized)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, 10)
    }
    
    // MARK: - Images Section
    private var imagesSection: some View {
        HStack(spacing: 10) {
            VStack(spacing: 12) {
                Text("FaceView.yourFace".localized)
                    .font(.headline)
                    .foregroundColor(.blue)
                
                ImageDisplayCard(
                    image: viewModel.capturedImage,
                    placeholder: "camera.fill",
                    placeholderText: "FaceView.save".localized,
                    size: CGSize(width: 140, height: 180)
                )
            }.onTapGesture {
                viewModel.captureFace()
            }
            
            VStack {
                Image(systemName: "arrow.left.arrow.right")
                    .font(.title2)
                    .foregroundColor(.orange)
                
                Text("VS")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.orange)
            }
            .frame(width: 50)
       
            VStack(spacing: 12) {
                Text("FaceView.yourPicture".localized)
                    .font(.headline)
                    .foregroundColor(.green)
                
                ImageDisplayCard(
                    image: viewModel.galleryImage,
                    placeholder: "photo.fill",
                    placeholderText: "FaceView.gallery".localized,
                    size: CGSize(width: 140, height: 180)
                )
            }
            .onTapGesture {
                viewModel.checkPhotoLibraryPermission()
            }
        }
        .padding(.vertical, 10)
        
    }
    
    // MARK: - Buttons Section
    private var buttonsSection: some View {
        VStack(spacing: 15) {
            // Compare button
            StyledButton(
                title: "FaceView.compareFaceDif".localized,
                icon: "person.2.fill",
                color: .purple,
                isEnabled: viewModel.canCompare,
                isFullWidth: true
            ) {
                viewModel.compareFaces()
            }
            
            // Reset button
            if viewModel.capturedImage != nil || viewModel.galleryImage != nil {
                StyledButton(
                    title: "FaceView.reset".localized,
                    icon: "arrow.clockwise",
                    color: .orange,
                    isEnabled: true,
                    isFullWidth: true
                ) {
                    viewModel.resetFlow()
                }
            }
        }
    }
    
    // MARK: - Result Section
    private var resultSection: some View {
        VStack(spacing: 16) {
            Text("FaceView.result".localized)
                .font(.headline)
                .foregroundColor(.primary)
            
            ResultCard(similarity: viewModel.similarityResult)
        }
        .padding(.top, 10)
    }
   
}

#Preview {
    FaceComparisonView()
}

