# 📖 Runbook Operativo del Piloto Técnico — FurgoKid (3 Conductores)

**Estado:** Documento oficial de preparación para piloto cerrado.  
**Modo:** Solo lectura / Documentación estricta (Sin ejecución ni modificaciones de código).  
**Objetivo:** Establecer el protocolo de pruebas de campo en dispositivos físicos (Samsung, Motorola, Xiaomi) para certificar el rendimiento del GPS en segundo plano, la estabilidad de la batería y la integridad de la plataforma antes del lanzamiento en Google Play Store.

---

## 1. Requisitos Previos

- **APK Exacto a Utilizar:**
  - Ruta local: `C:\Users\Stack\Desktop\FurgoKid-Staging-v1.0.0.apk`
  - ID de Build EAS: `eb273e42-7cd3-4f7a-ace3-c0bde16062c7`
- **Proyecto Firebase:** Entorno exclusivo de Staging (`furgokid-staging`).
- **Procedimiento de Autenticación:** Inicio de sesión mediante correo y contraseña generados en la app o cuentas sintéticas pre-creadas.
- **Aprobación de Conductores:** El administrador debe marcar explícitamente `approved: true` y `driverRequestStatus: 'approved'` en el documento de Firestore `users/{uid}` para los 3 conductores del piloto.
- **Permisos del Dispositivo:**
  - Ubicación: `"Permitir todo el tiempo"` (_Allow all the time_ / Background Location).
  - Notificaciones: Permitidas (_Post Notifications_).
- **Configuración de Optimización de Batería (Crítico para OEMs):**
  - Desactivar el ahorro de energía agresivo (_Battery Saver_) y excluir a la aplicación FurgoKid de la suspensión de segundo plano (_Optimización de batería: No optimizar_ en Samsung Device Care, Xiaomi Security / MIUI Battery Saver, y Motorola Battery Manager).
- **Cuentas de Prueba (Sintéticas):**
  - Conductor 1 (Samsung): `driver.samsung@furgokid.test` (Patente: `SAMS-01`)
  - Conductor 2 (Motorola): `driver.moto@furgokid.test` (Patente: `MOTO-02`)
  - Conductor 3 (Xiaomi): `driver.xiaomi@furgokid.test` (Patente: `XIAO-03`)
  - Apoderado de Prueba: `parent.test@furgokid.test`

---

## 2. Matriz de Pruebas por Dispositivo (Samsung, Motorola, Xiaomi)

| Caso de Prueba              | Descripción de la Acción                                                          | Samsung (One UI)    | Motorola (My UX)    | Xiaomi (MIUI / HyperOS) |
| :-------------------------- | :-------------------------------------------------------------------------------- | :------------------ | :------------------ | :---------------------- |
| **1. GPS en Movimiento**    | Iniciar ruta y recorrer 3 km en vehículo a velocidad variable.                    | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **2. GPS Detenido**         | Mantener el vehículo detenido 10 minutos (verificar frecuencia de reposo de 15s). | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **3. Pantalla Apagada**     | Bloquear el teléfono durante 15 minutos en trayecto activo (Doze Mode).           | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **4. App Minimizada**       | Cambiar a otra aplicación (ej. WhatsApp o Navegador) por 10 minutos.              | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **5. Reconexión 4G**        | Activar Modo Avión por 30 segundos y desactivarlo para medir reconexión.          | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **6. Pérdida GPS**          | Entrar a zona sin señal GPS temporalmente y verificar recuperación.               | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **7. Finalización de Ruta** | Presionar 'Terminar Ruta' y verificar limpieza de estado en Firestore.            | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL | [ ] PASS / [ ] FAIL     |
| **8. Drenaje de Batería**   | Medir porcentaje de batería consumido tras 45 minutos de ruta continua.           | [ ] % por hora      | [ ] % por hora      | [ ] % por hora          |

---

## 3. Métricas y Telemetría a Registrar

- **Ubicaciones Esperadas vs. Recibidas:** Conteo de puntos publicados en `matches/{matchId}/tracking/current`.
- **Porcentaje de Continuidad:** `(Ubicaciones Recibidas / Ubicaciones Teóricas Esperadas) * 100`.
- **Intervalo Promedio:** Tiempo en segundos entre actualizaciones consecutivas en movimiento.
- **Máxima Interrupción:** Mayor periodo de tiempo sin registros de GPS en Firestore durante el trayecto con pantalla apagada.
- **Operaciones Firestore:** Conteo de lecturas y escrituras estimadas durante el turno de prueba.
- **Errores (Sentry):** Monitoreo de excepciones no controladas en el dashboard de Sentry (`environment: staging`).

---

## 4. Criterios de Aprobación (PASS / FAIL)

- **Continuidad GPS Mínima:** $\ge 95\%$ de los puntos esperados registrados en Firestore.
- **Seguridad de Menores:** Cero exposición de datos sensibles o ubicación en enlaces públicos sin autenticación.
- **Cero Errores Críticos:** Ausencia de bloqueos (_ANRs_ o cierres repentinos de app).
- **Recuperación de Red:** Reanudación automática del envío de coordenadas en menos de 10 segundos tras restaurar la conectividad 4G.
- **Protocolo ante Fallo (FAIL):** Si un dispositivo no alcanza el 95% de continuidad, se revisará la configuración de optimización de batería del fabricante específico y se repetirá la prueba antes de autorizar el pase a producción.

---

## 5. Seguridad y Datos Sintéticos

- **Fase 1 (Pruebas Técnicas):** Uso exclusivo de patentes falsas (`ABCD-12`, `TEST-99`) y nombres de alumnos ficticios.
- **Fase 2 (Participantes Reales):** Transición a padres y conductores reales únicamente tras verificar el consentimiento informado y la activación de los flujos de autorización legal de pasajeros (`PassengerAuthorizationScreen.tsx`).

---

## 6. Informe Final y Estructura Operativa

### Plantilla de Registro de Incidencias (Incidents Log)

| ID Incidencia | Dispositivo | Hora | Descripción del Sucesor | Severidad (Baja/Media/Alta) | Estado (Resuelto/Pendiente) |
| :------------ | :---------- | :--- | :---------------------- | :-------------------------- | :-------------------------- |
| INC-001       | —           | —    | —                       | —                           | —                           |

- **Procedimiento de Reversión (Rollback):** En caso de fallo crítico en el APK de staging, conservar el APK anterior (`v0.9.x` si aplica) o reinstalar la versión estable desde EAS builds.
- **Responsables del Piloto:** Propietario del proyecto (Autorización y validación comercial) y equipo técnico de ingeniería (Monitoreo de Sentry y Firestore).
