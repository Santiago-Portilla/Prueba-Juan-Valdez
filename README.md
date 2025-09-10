# 🛍️ Products API + Flutter App

Este repositorio contiene un proyecto fullstack compuesto por:

## 🔹 Backend (Spring Boot)
- CRUD de productos con **Java 21 + Spring Boot**.  
- Persistencia con **H2 Database** (modo archivo).  
- Arquitectura en capas: **Entidad**, **Repositorio (DAO)**, **Servicio**, **Controlador**.  
- Endpoints REST bajo `/api/products`.  
- Consola H2 disponible en `http://localhost:8080/h2-console`.  

## 🔹 Frontend (Flutter)
- Consumo de API con **Dio**.  
- Manejo de estado con **Riverpod**.  
- Persistencia local de favoritos con **SharedPreferences**.  
- **Feature Flags** para mostrar sección de “Ofertas”.  
- Integración nativa:
  - Android (Kotlin/Java): nivel de batería.  
  - iOS (Swift): nivel de batería.  
- Pruebas unitarias y de widgets con cobertura >70%.  

## 📂 Estructura
```
/products-api   → Backend Spring Boot  
/app_flutter    → App móvil Flutter  
```

## 🚀 Ejecución

### Backend
```bash
cd products-api
mvn spring-boot:run
```
- API: `http://localhost:8080/api/products`  
- H2 Console: `http://localhost:8080/h2-console`

### Frontend
```bash
cd app_flutter
flutter pub get
flutter run --dart-define=API_BASE=http://10.0.2.2:8080   # Android emulador
flutter run --dart-define=API_BASE=http://localhost:8080 # Windows/Web
```

## 🧪 Pruebas Flutter
```bash
flutter test --coverage
```
Cobertura actual: **≈73%**

## 📖 Tecnologías
- **Backend**: Spring Boot, Java 21, Maven, H2 Database.  
- **Frontend**: Flutter, Dart, Riverpod, Dio, SharedPreferences.  
- **Nativo**: Android (Kotlin/Java), iOS (Swift).  

---

## 🔗 Diagrama de arquitectura

```mermaid
flowchart LR
    subgraph Backend [Spring Boot API]
      Controller[ProductController] --> Service[ProductService] --> Repo[ProductRepository] --> DB[(H2 Database)]
    end

    subgraph Frontend [Flutter App]
      UI[Flutter UI] --> State[Riverpod State]
      State --> Dio[Dio Client] --> API[HTTP /api/products]
      UI --> Local[SharedPreferences (Favoritos)]
      UI --> Native[Battery Channel (Android/iOS)]
    end

    API <---> Controller
```

---

✨ Proyecto de ejemplo para prueba técnica: integra un backend en Java con una app móvil multiplataforma.
