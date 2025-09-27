//
//  FaceSDKManager.swift
//  PruebaFaceSDK
//
//  Created by Cristian Garcia on 26/9/25.
//
import FaceSDK

enum FaceSDKError: Error, LocalizedError {
    case userCancelled
    case sdkError(String)
    case timeout
    case noResults

    var errorDescription: String? {
        switch self {
        case .userCancelled:
            return "El usuario canceló la operación."
        case .sdkError(let message):
            return message
        case .timeout:
            return "La operación tardó demasiado tiempo y se agotó el límite de procesamiento."
        case .noResults:
            return "No se pudieron obtener resultados de la comparación."
        }
    }
}

protocol FaceSDKManagerProtocol {
    /// Inicializa el SDK
    func inicializateService()
    
    /// Desinicializa el SDK
    func deinitialize()
   
}
// MARK: - FaceSDK Manager
// MARK: - FaceSDKManager
class FaceSDKManager : FaceSDKManagerProtocol {
    static let shared = FaceSDKManager()
    private init() {}
    
    /// Inicializa el SDK si aún no está inicializado
    func inicializateService() {
        if !FaceSDK.service.isInitialized {
            FaceSDK.service.initialize { success, error in
                if success {
                    print("SDK inicializado correctamente")
                } else {
                    print("Error al inicializar SDK: \(error?.localizedDescription ?? "Desconocido")")
                }
            }
        } else {
            print("SDK ya había sido inicializado")
        }
    }
    
    /// Desinicializa el SDK
    func deinitialize() {
        if FaceSDK.service.isInitialized {
            FaceSDK.service.deinitialize()
        }
    }
    
    /// Lanza la captura de cara desde cualquier view controller
    func captureFace(
        from rootViewController: UIViewController,
        completion: @escaping (Result<UIImage, FaceSDKError>) -> Void
    ) {
        FaceSDK.service.presentFaceCaptureViewController(
            from: rootViewController,
            animated: true
        ) { response in
            DispatchQueue.main.async {
                if let image = response.image?.image {
                    completion(.success(image))
                } else if let error = response.error {
                    // Revisar si el SDK devuelve un código o mensaje de timeout
                    if error.localizedDescription.contains("timeout") {
                        completion(.failure(.timeout))
                    } else {
                        completion(.failure(.sdkError(error.localizedDescription)))
                    }
                } else {
                    completion(.failure(.userCancelled))
                }
            }
        }
    }

    func matchFaces(request: MatchFacesRequest, completion: @escaping (Result<Float, FaceSDKError>) -> Void) {
        FaceSDK.service.matchFaces(request) { result in
            DispatchQueue.main.async {
                if let comparison = result.results.first,
                   let similarity = comparison.similarity?.floatValue {
                    completion(.success(similarity))
                } else if let error = result.error {
                    completion(.failure(.sdkError(error.localizedDescription)))
                } else {
                    completion(.failure(.noResults))
                }
            }
        }
    }
}


