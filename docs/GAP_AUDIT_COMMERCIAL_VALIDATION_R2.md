# 🔍 Auditoría de Brechas y Validación Comercial (Ronda 2) — FurgoKid

**Rol:** CTO + Director Comercial + Product Manager + Growth Analyst + Especialista en Monetización  
**Modo:** Investigación profunda, solo lectura (Sin modificaciones de código ni cobros).

---

## 1. Precios y Modelo de Negocio

- **Precios en Código:** En `src/services/premiumService.ts` y sus pruebas (`src/__tests__/premiumService.test.ts`), el precio de la **Suscripción Premium** está configurado en **$4.99 USD / mes**.
- **Documentos Comerciales:** En `docs/MARKETING_MASTER_PLAN.md`, se estipula $4.99 USD/mes para remover anuncios y habilitar alertas de proximidad prioritarias.
- **Estado de Precios:** **Propuesto / No implementado en pasarela real** (la lógica de suscripción local y mock existe en código, pero la pasarela de pago con Mercado Pago o Webpay está planificada para la versión `v1.1.0`).
- **Tabla de Precios y Monetización:**

| Producto / Plan                     | Precio          | Moneda    | Fuente Técnica / Documental       | Estado                              |
| :---------------------------------- | :-------------- | :-------- | :-------------------------------- | :---------------------------------- |
| **Versión Gratuita (Apoderado)**    | $0              | USD       | `MARKETING_MASTER_PLAN.md`        | Implementado (Funcionalidades base) |
| **Suscripción Premium (Apoderado)** | $4.99           | USD       | `src/services/premiumService.ts`  | Propuesto / Mock implementado       |
| **Publicidad AdMob**                | Variable (eCPM) | USD       | `src/config/AdMobConfig.js`       | Desactivado por diseño en código    |
| **Destacar Furgón (Conductor)**     | Variable        | USD / CLP | `MARKETING_MASTER_PLAN.md`        | Planificado                         |
| **Comisión de Paseos de Curso**     | 5% - 8%         | %         | `SPECIAL_TRIPS_EXPANSION_PLAN.md` | Planificado                         |

---

## 2. Usuarios y Tracción Actual

- **Usuarios Registrados en Producción:** 0 (Fase de pre-lanzamiento / Piloto en `staging`).
- **Conductores y Apoderados Activos:** Datos de prueba y cuentas sintéticas en Firebase Staging (`furgokid-staging`).
- **Analítica:** `src/services/analyticsService.ts` implementa eventos personalizados de Firebase Analytics (intentos de búsqueda, conversiones de solicitudes, errores de app), pero aún no cuenta con tráfico masivo de producción histórico.

---

## 3. Validación del Producto Comercial

- **Puntos Fuertes en Validación:**
  - Seguimiento GPS en segundo plano con resiliencia a modo Doze (`backgroundLocation.js`, `locationService.js`).
  - Autenticación segura y persistencia de sesión cifrada (`AuthContext.js`, `secureStorage.ts`).
  - Máquina de estados de custodia (FSM) y entrega segura con PIN OTP de 4 dígitos (`custodyChain.js`).
- **Limitaciones / Riesgos de Abandono:**
  - Dependencia estricta de permisos de ubicación en segundo plano en Android 14/15, lo que requiere un onboarding visual muy claro para evitar que los conductores nieguen el permiso por error.

---

## 4. QR y Viralización

- **Generación de QR:** No existe un generador de QR automático nativo en código fuente aún (está especificado conceptualmente en el plan de marketing como kit imprimible en PDF).
- **Enlaces de Seguimiento Compartido:** Implementado mediante `trackingShares` (`firestore.rules`, `webTrackingService.js`, `TrackingMap.js`), permitiendo generar URLs públicas temporales protegidas para el grupo de WhatsApp del curso.

---

## 5. Seguridad y Privacidad Comercial (COPPA / GDPR)

- **Protección de Menores:** El sistema implementa anonimización de datos de menores (`gdprService.ts`, `GDPRSettingsScreen.tsx`).
- **Reglas de Firestore:** 93/93 pruebas unitarias de seguridad en verde (`tests/firestore.rules.test.ts`), garantizando que ningún usuario no autorizado pueda leer ubicaciones o perfiles de menores.

---

## 6. Marca y Activos Disponibles

- **Logotipos y Assets:** Generados, optimizados y guardados en `assets/images/logo-horizontal.png` (1200x320 px) y `assets/images/icon-shield-van.png` (1024x1024 px), junto con los íconos de Expo en `assets/` (`icon.png`, `adaptive-icon.png`, `splash.png`, `favicon.png`).
- **Guía de Marca:** Documentada en `docs/BRAND_LOGO_ASSETS_GUIDE.md`.

---

## 7. Mercado y Competencia en Chile

- **Competencia Indirecta:** Grupos de WhatsApp informales, llamadas perdidas, planillas Excel de colegios.
- **Ventaja Definitiva de FurgoKid:** Cero distracciones al volante para el conductor (notificaciones automáticas) y trazabilidad jurídica/seguridad absoluta para los padres mediante PIN OTP.

---

## 8. Costos y Escalabilidad (Firebase Spark/Blaze)

- **Costo por Usuario:** Extremadamente bajo bajo el modelo serverless de Firebase Cloud Functions Gen 2 y Firestore. Las lecturas/escrituras de GPS están optimizadas con frecuencia adaptativa (5s en movimiento / 15-30s en reposo) para minimizar costos de base de datos.

---

## 9. Operación Comercial (Primeros 10 Conductores)

1. Reclutamiento directo de 10 transportistas en una comuna piloto (ej. Maipú o Las Condes).
2. Instalación del APK Staging o versión de Play Store.
3. Creación asistida de perfil y ruta de prueba.
4. Entrega del kit con el código QR para sus furgones.

---

## 10. Información que Todavía Necesita del Propietario (Preguntas Pendientes)

1. ¿Cuál es el precio exacto en pesos chilenos (CLP) aprobado para la suscripción mensual de apoderados ($4.99 USD)?
2. ¿Cuál será la comuna o sector específico de Santiago / Chile donde iniciaremos el piloto cerrado con los primeros 10 conductores?
3. ¿Tenemos una cuenta de Mercado Pago Chile activa y lista con sus credenciales (`PUBLIC_KEY` / `ACCESS_TOKEN`) para integrar los pagos?
4. ¿Cuál es la fecha estimada oficial para salir a la tienda pública de Google Play?
5. ¿Existe un presupuesto aprobado para pauta inicial en Meta Ads ($5-$10 USD/día)?
6. ¿Se cuenta con alianzas formales con algún colegio o centro de padres para el arranque?
7. ¿Deseas que el soporte técnico inicial sea atendido vía WhatsApp Business o mediante ticket in-app?
8. ¿Cuál es el nombre de la razón social o persona natural bajo la cual operará la pasarela de pagos?
9. ¿Se realizarán capacitaciones presenciales o en video con los primeros transportistas?
10. ¿Cuáles son los objetivos comerciales cuantitativos para los primeros 30 y 60 días tras el lanzamiento?

---

### 📊 Formato Final del Informe

- **A. Datos confirmados:** Arquitectura Firebase/Expo, reglas de seguridad de Firestore (93/93), sistema GPS en segundo plano, FSM de custodia, logotipo horizontal oficial.
- **B. Datos encontrados pero no aprobados:** Precios en código ($4.99 USD/mes en `premiumService.ts`), que requieren confirmación formal en CLP.
- **C. Datos que requieren validación técnica:** Comportamiento real de consumo de batería en dispositivos Android de gama baja durante trayectos de 1 hora con GPS continuo.
- **D. Datos que requieren investigación externa:** Estadísticas oficiales actualizadas del Ministerio de Transportes de Chile sobre flotas escolares inscritas.
- **E. Datos que solo puede proporcionar el propietario:** Las 10 preguntas listadas en la sección 10 (precios en CLP, comuna piloto, presupuesto de pauta, credenciales de Mercado Pago).
- **F. Riesgos comerciales:** Resistencia inicial al cambio de hábitos por parte de conductores acostumbrados al papel o WhatsApp.
- **G. Bloqueos para lanzar:** Ninguno técnico; únicamente la definición comercial de precios y la habilitación de la pasarela de pagos.
- **H. Preguntas pendientes numeradas:** Las 10 preguntas de la sección 10.
- **I. Recomendación de siguiente paso:** Definir la comuna piloto y las respuestas a las 3 primeras preguntas del propietario para iniciar el reclutamiento de los primeros 10 conductores.
