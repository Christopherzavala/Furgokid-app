import 'dotenv/config';

/**
 * IMPORTANTE - SEGURIDAD:
 *
 * FIREBASE API KEY RESTRICTIONS (Configurar en Firebase Console):
 * - Android: Restringir a package name 'com.furgokid.app'
 * - iOS: Restringir a bundle ID 'com.furgokid.app'
 * - Web: Restringir a dominios autorizados
 *
 * Ir a: Firebase Console → Project Settings → General → Web API Key → Application restrictions
 */

export default {
  expo: {
    name: 'FurgoKid',
    slug: 'furgokid',
    scheme: 'furgokid',
    version: '1.0.0',
    orientation: 'portrait',
    icon: './assets/images/icon-shield-van.png',
    userInterfaceStyle: 'light',
    splash: {
      image: './assets/images/logo-horizontal.png',
      resizeMode: 'contain',
      backgroundColor: '#F8FAFC',
    },
    assetBundlePatterns: ['assets/**/*'],
    jsEngine: 'hermes',
    ios: {
      supportsTablet: true,
      bundleIdentifier: 'com.furgokid.app',
      jsEngine: 'hermes',
      config: {
        googleMapsApiKey: process.env.GOOGLE_MAPS_API_KEY,
      },
    },
    android: {
      adaptiveIcon: {
        foregroundImage: './assets/images/icon-shield-van.png',
        backgroundColor: '#0B1F3A',
      },
      package: 'com.furgokid.app',
      jsEngine: 'hermes',
      enableProguardInReleaseBuilds: true,
      enableShrinkResourcesInReleaseBuilds: true,
      permissions: [
        'ACCESS_FINE_LOCATION',
        'ACCESS_COARSE_LOCATION',
        'ACCESS_BACKGROUND_LOCATION',
        'FOREGROUND_SERVICE',
        'FOREGROUND_SERVICE_LOCATION',
        'POST_NOTIFICATIONS',
      ],
      config: {
        googleMaps: {
          apiKey: process.env.GOOGLE_MAPS_API_KEY,
        },
      },
    },
    web: {
      favicon: './assets/images/icon-shield-van.png',
    },
    plugins: [
      [
        'expo-location',
        {
          locationAlwaysAndWhenInUsePermission:
            'Permitir FurgoKid usar tu ubicación para rastrear el transporte escolar.',
        },
      ],
      'expo-font',
    ],
    extra: {
      firebaseApiKey: process.env.EXPO_PUBLIC_FIREBASE_API_KEY,
      firebaseAuthDomain: process.env.EXPO_PUBLIC_FIREBASE_AUTH_DOMAIN,
      firebaseProjectId: process.env.EXPO_PUBLIC_FIREBASE_PROJECT_ID,
      firebaseStorageBucket: process.env.EXPO_PUBLIC_FIREBASE_STORAGE_BUCKET,
      firebaseMessagingSenderId: process.env.EXPO_PUBLIC_FIREBASE_MESSAGING_SENDER_ID,
      firebaseAppId: process.env.EXPO_PUBLIC_FIREBASE_APP_ID,
      googleMapsApiKey: process.env.GOOGLE_MAPS_API_KEY,
      // Public web pages (GitHub Pages)
      privacyPolicyUrl: 'https://christopherzavala.github.io/Furgokid-app/docs/privacy-policy.html',
      termsOfServiceUrl:
        'https://christopherzavala.github.io/Furgokid-app/docs/terms-of-service.html',
      SENTRY_DSN: process.env.SENTRY_DSN,
      SENTRY_ENABLED: process.env.SENTRY_ENABLED,
      APP_VARIANT: process.env.APP_VARIANT || 'development',
      eas: {
        projectId: 'a73187e9-3163-4996-bc85-9ad0e038d81e',
      },
    },
    owner: 'christopher69',
    updates: {
      url: 'https://u.expo.dev/a73187e9-3163-4996-bc85-9ad0e038d81e',
    },
    runtimeVersion: '1.0.0',
  },
};
