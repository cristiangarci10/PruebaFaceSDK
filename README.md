# PruebaFaceSDK

## Descripción de la solución

PruebaFaceSDK es una aplicación de ejemplo que permite capturar y comparar imágenes faciales utilizando el **FaceSDK**.  
Permite seleccionar una imagen de la galería o capturarla en vivo con la cámara, y calcula la similitud entre ambas caras.

---

## Patrones utilizados

- **MVVM (Model-View-ViewModel)**:  
  Separación clara entre la interfaz de usuario (Views), la lógica de negocio (ViewModels) y los modelos de datos.
- **Singleton**:  
  `FaceSDKManager` se implementa como singleton para garantizar una única instancia del SDK.
- **Protocolos y Mocking**:  
  Se utilizan protocolos en especial el que ha sido creado para el SDK obligando asi a las clases que lo implementen a inicializarlo y desinicializarlo. Además de mocks para **tests unitarios**.

---

## Decisiones técnicas destacadas

- **Swift Package Manager**:  
  Todas las dependencias externas se gestionan mediante SPM para mantener el proyecto reproducible y ligero.
- **Frameworks binarios**:  
  El `FaceSDK` se incluye en `Vendor/FaceSDK.xcframework` para que cualquier desarrollador pueda compilar el proyecto sin necesidad de instalar manualmente el SDK.
- **Unit Testing con Mocks**:
  Se crearon mocks de `PermissionService` para testear ViewModels sin tocar la UI ni el SDK real.
- **Optimizacion del SDK**:
  Se crearon una precisa implementación para que el SDK solo funcione cuando se le necesita como indica la documentación pero hay problemas con el servicio en determinados momentos que se han abordado con una serie de decisiones de inicializacion y desinicialización concretas
---

## Aspectos que se podrían mejorar o extender

- Manejo de permisos y alertas podría centralizarse en un servicio global para reutilización en toda la app.  
- Añadir más idiomas a la app.
- Mejorar la experiencia visual al mostrar imágenes comparadas (scaling, placeholders, animaciones).  
- Integrar almacenamiento seguro para resultados de comparaciones o historial de imágenes. 

---

## Cómo usar el proyecto

1. Clonar el repositorio:

```bash
git clone https://github.com/cristiangarci10/PruebaFaceSDK.git
