# 📖 Guía Definitiva de Operaciones y Mantenimiento — FurgoKid

Esta guía concentra todos los **comandos, flujos y procedimientos operativos** para mantener, probar, desplegar y actualizar la plataforma **FurgoKid** de forma 100% autónoma.

---

## 🛠️ 1. Comandos de Verificación Pre-Commit (Garantía de Calidad)

Antes de hacer cualquier commit o integrar cambios, ejecuta estos 4 comandos en tu terminal de PowerShell:

```powershell
# 1. Verificación de Tipos TypeScript (debe dar 0 errores)
npm run type-check

# 2. Linter Estricto ESLint (debe dar 0 errores y 0 advertencias)
npm run lint

# 3. Suite de Pruebas Unitarias del Cliente (32/32 suites pasadas)
npx jest src --watchAll=false

# 4. Suite de Pruebas del Backend Cloud Functions (35/35 suites pasadas)
npm --prefix functions test

# 5. Validación de Contratos de Seguridad
node scripts/validate-security-workflows.js
```

---

## 🔥 2. Comandos de Despliegue de Backend (Firebase)

### Para Entorno Staging (`furgokid-staging`):

```powershell
# Seleccionar proyecto staging
firebase use staging

# Desplegar Reglas de Firestore y Funciones de 2ª Generación
firebase deploy --only firestore:rules,functions -P staging
```

### Para Entorno Producción (`furgokid`):

```powershell
# Seleccionar proyecto producción
firebase use production

# Desplegar Reglas y Funciones definitivas
firebase deploy --only firestore:rules,functions -P production
```

---

## 📦 3. Compilación de APK (Staging) y App Bundle AAB (Producción)

Dado que la compilación se realiza a través de **GitHub Actions** (para ahorrar recursos y mantener la compilación aislada):

### Paso a Paso en GitHub:

1. Ir al repositorio en GitHub: `Christopherzavala/Furgokid-app`.
2. Pestaña **Actions** $\rightarrow$ seleccionar workflow **`EAS Build (manual)`**.
3. Hacer clic en **Run workflow**:
   - **Para APK Staging (Pruebas de Campo):**  
     `profile: staging` | `platform: android` | `branch: main`
   - **Para AAB Producción (Google Play Store):**  
     `profile: production` | `platform: android` | `branch: main`

---

## 🐙 4. Comandos Diarios de Git & Sincronización

```powershell
# Configurar credencial oficial si cambia de equipo
git config user.name "Christopherzavala"
git config user.email "christopher.zaval4@gmail.com"

# Ver estado actual
git status --short

# Subir cambios
git add .
git commit -m "feat/fix: descripción corta del cambio"
git push origin main
```

---

## 🎨 5. Regeneración Automática de Assets de Marca

Si en el futuro deseas ajustar o regenerar las imágenes oficiales (`icon.png`, `adaptive-icon.png`, `splash.png`, `favicon.png`):

```powershell
# Ejecuta el script generador nativo desde la raíz del proyecto
powershell -ExecutionPolicy Bypass -File scripts/generate-brand-assets.ps1
```

---

## 📊 6. Paneles de Monitoreo Post-Lanzamiento

- **Firebase Staging Console:** `https://console.firebase.google.com/project/furgokid-staging/overview`
- **Sentry Errors Dashboard:** `https://furgokid.sentry.io/issues/`
- **Expo / EAS Build Dashboard:** `https://expo.dev/accounts/christopher69/projects/furgokid/builds`
