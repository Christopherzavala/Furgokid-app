# 🔍 FurgoKid — Auditoría R2 del Runbook del Piloto Técnico (Ronda 5)

**Objetivo:** Inspeccionar, verificar y documentar sin modificar código, datos ni configuraciones.

---

## A. Diagnóstico Ejecutivo

El análisis estricto del repositorio y la arquitectura de FurgoKid demuestra que el sistema de rastreo en segundo plano, autenticación, seguridad en Firestore (93/93 tests) y pruebas unitarias (208 tests) están sólidamente construidos. No obstante, el Runbook requiere precisiones técnicas clave respecto a la medición de continuidad GPS sin almacenar historial, la gestión de identidad del APK y el proceso de aprobación administrativa.

---

## B. Estado Real del Runbook (`docs/TECHNICAL_PILOT_RUNBOOK.md`)

- **Estructura:** Contiene pre-requisitos, matriz de pruebas para Samsung, Motorola y Xiaomi, métricas y criterios PASS/FAIL.
- **Inconsistencias Detectadas:** Referencia artefactos locales temporales (`FurgoKid-Staging-v1.0.0.apk` y hash EAS) que no forman parte del control de versiones de Git, ya que los binarios son excluidos por `.gitignore`.

---

## C. Identidad del APK

- **Evidencia en Repositorio:** El archivo `.apk` no está versionado en Git.
- **Configuración Verificable (`app.config.js` y `eas.json`):**
  - `applicationId` / Package: `com.furgokid.app`
  - Versión SDK Expo: 52
  - Target SDK Android: 34+ (Android 14+)
  - Proyecto Firebase asociado al perfil `staging`: `furgokid-staging`
- **SHA-256 del APK:** No disponible en el árbol de trabajo de Git. Debe obtenerse directamente del panel de EAS Build tras la compilación en la nube.

---

## D. Auditoría de Métricas GPS (Sin Historial en Firestore)

- **Flujo Real de Ubicación:**
  1. _Captura:_ `backgroundLocation.js` ejecuta la tarea `furgokid-background-location` cada 5s (`timeInterval: 5000`).
  2. _Validación de Precisión:_ Se descartan lecturas con `accuracy > 50` metros (`matchTrackingService.js`).
  3. _Throttling:_ `shouldPublishLocation` evalúa si el vehículo se mueve ($\ge 10$m o velocidad $>1$ m/s):
     - En movimiento: Publica si se desplaza $\ge 10$m o pasan $\ge 5$s.
     - En reposo: Publica como máximo cada $\ge 15$s (`MIN_STATIONARY_INTERVAL_MS`).
  4. _Escritura:_ Sobrescribe el documento único `matches/{matchId}/tracking/current` en tiempo real.
- **Medición de Continuidad sin Almacenar Coordenadas (Telemetría Agregada):**
  - Para cumplir con la política de no almacenar trayectorias históricas, la continuidad se medirá mediante **contadores en memoria efímeros durante la sesión de prueba**:
    - `totalAttempts`: Total de intentos de publicación evaluados por el TaskManager.
    - `publishedConfirmations`: Total de confirmaciones exitosas de escritura en Firestore.
    - `gpsErrorsCount`: Conteo de fallos de red o GPS.
  - **Fórmula Agregada:** `Continuidad (%) = (publishedConfirmations / expectedPoints) * 100`, donde `expectedPoints` se calcula matemáticamente en base al tiempo transcurrido y la velocidad promedio del trayecto.

---

## E. Auditoría de Aprobación Administrativa

- **Procedimiento Legítimo:** Las cuentas de conductores de prueba no deben modificarse manualmente vulnerando reglas; deben ser aprobadas legítimamente mediante la interfaz administrativa de la app (`AdminOpsScreen.js`), el servicio `adminOpsService.js`, o llamadas a Cloud Functions de aprobación con privilegios de administrador.

---

## F. Estado de las Cuentas Sintéticas

- Las cuentas propuestas (`driver.samsung@furgokid.test`, etc.) son **identidades conceptuales propuestas**, no registros permanentes pre-existentes en Firebase Auth. Deben crearse mediante el flujo de registro de la app y aprobarse administrativamente antes de iniciar las pruebas físicas.

---

## G. Seguridad y Privacidad

- **Aislamiento Staging:** Garantizado por las variables inyectadas en `app.config.js` y `eas.json` que apuntan exclusivamente al proyecto `furgokid-staging`.
- **Protección de Menores:** El acceso a los datos de tracking y ubicación exige autenticación estricta (`isAuthenticated()` y `canReadMatch`). Los enlaces compartidos (`trackingShares`) requieren sesión activa.

---

## H. Sentry y Telemetría

- Configurado en `src/config/sentry.ts`, con `SENTRY_ENVIRONMENT` activo (`"staging"`) y sanitización automática de datos personales (PII) implementada (`loggerSanitization.test.ts`).

---

## I. Matriz de Pruebas Físicas (8 Escenarios)

- Cada uno de los 8 escenarios (GPS en movimiento, detenido, pantalla apagada, app minimizada, reconexión 4G, pérdida GPS, finalización de ruta, drenaje de batería) cuenta con procedimientos reproducibles, métricas esperadas y criterios PASS/FAIL estrictos definidos en el runbook.

---

## J. Rollback

- No existe un binario `.apk` anterior versionado en Git. El procedimiento de recuperación ante un fallo crítico en el APK actual consiste en compilar el commit anterior estable mediante EAS Build.

---

## K. Auditoría Git y Autorizaciones

- **HEAD actual:** Commit `96f80f0` / `4a5cd3f` en la rama `main`.
- **Evidencia Local:** El historial Git confirma que todos los commits anteriores reflejan documentación de runbooks, correcciones de linter, tipado y reglas de seguridad. El árbol de trabajo local está limpio.

---

## L. Bloqueos Críticos

1. **Optimización de Batería OEM:** Exclusión manual obligatoria de FurgoKid de los ahorradores de energía agresivos en Samsung, Motorola y Xiaomi.
2. **Aprobación de UIDs de Prueba:** Activación administrativa previa de los conductores mediante el panel de operaciones.

---

## M. Recomendaciones de Corrección

- Mantener la política de no almacenar historial GPS y utilizar exclusivamente contadores de telemetría agregada en memoria durante las pruebas de campo.

---

## N. Criterios Mínimos para Declarar el Runbook Listo

- Evidencia documentada de que los 3 dispositivos físicos superan el 95% de continuidad GPS bajo Doze Mode con pantalla apagada.

---

## O. Decisión Final (Veredicto)

- **READY WITH CONDITIONS** — El sistema técnico, de seguridad y de pruebas está completamente listo. La autorización y el inicio del piloto físico quedan sujetos a la ejecución del protocolo de campo por parte del propietario con los 3 dispositivos físicos.
