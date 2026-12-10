import { Ionicons } from '@expo/vector-icons';
import Constants from 'expo-constants';
import { LinearGradient } from 'expo-linear-gradient';
import { useEffect, useState } from 'react';
import { Alert, FlatList, StatusBar, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import AdBannerComponent from '../components/AdBannerComponent';
import EmptyState from '../components/EmptyState';
import { useAuth } from '../context/AuthContext';
import { getActiveParentMatches } from '../services/matchTrackingService';
import toastService from '../services/toastService';

const ParentHomeScreen = ({ navigation }) => {
  const { user, userProfile, signOut } = useAuth();
  const [children] = useState([]); // Empty for now to show EmptyState
  const [activeMatches, setActiveMatches] = useState([]);

  useEffect(() => {
    let active = true;
    getActiveParentMatches()
      .then((matches) => {
        if (active) setActiveMatches(matches);
      })
      .catch(() => {
        if (active) setActiveMatches([]);
      });
    return () => {
      active = false;
    };
  }, []);

  const handleLogout = async () => {
    Alert.alert('Cerrar Sesión', '¿Estás seguro de que deseas cerrar sesión?', [
      { text: 'Cancelar', style: 'cancel' },
      {
        text: 'Cerrar Sesión',
        style: 'destructive',
        onPress: async () => {
          const result = await signOut();
          if (result.success) {
            toastService.success('Sesión cerrada', 'Has cerrado sesión correctamente.');
          } else {
            toastService.error('Error', 'No se pudo cerrar sesión: ' + result.error);
          }
        },
      },
    ]);
  };

  const getGreeting = () => {
    const hour = new Date().getHours();
    if (hour < 12) return '¡Buenos días,';
    if (hour < 20) return '¡Buenas tardes,';
    return '¡Buenas noches,';
  };

  const appVariant = Constants.expoConfig?.extra?.APP_VARIANT || 'development';
  const isStaging = appVariant === 'staging';

  return (
    <SafeAreaView style={styles.container}>
      <StatusBar barStyle="light-content" backgroundColor="#2196F3" />

      {/* HEADER */}
      <LinearGradient
        colors={user?.isOffline ? ['#607D8B', '#455A64'] : ['#2196F3', '#1976D2']}
        style={styles.header}
      >
        <View style={styles.headerContent}>
          <View>
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6 }}>
              <Text style={styles.welcomeText}>
                {user?.isOffline ? 'Modo Offline' : getGreeting()}
              </Text>
              {isStaging && (
                <View style={styles.stagingBadge}>
                  <Text style={styles.stagingBadgeText}>STAGING</Text>
                </View>
              )}
            </View>
            <Text style={styles.userName}>{user?.email?.split('@')[0] || 'Padre'}</Text>
          </View>
          <View style={styles.headerActions}>
            <TouchableOpacity
              style={styles.iconButton}
              onPress={() => navigation.navigate('Settings')}
              accessible={true}
              accessibilityLabel="Abrir configuración"
              accessibilityRole="button"
            >
              <Ionicons name="settings-outline" size={22} color="#fff" />
            </TouchableOpacity>
            <TouchableOpacity
              style={styles.profileButton}
              onPress={() => navigation.navigate('ParentProfile')}
              accessible={true}
              accessibilityLabel="Ver perfil"
              accessibilityRole="button"
            >
              <Ionicons name="person-circle" size={40} color="#fff" />
            </TouchableOpacity>
            <TouchableOpacity
              style={styles.logoutButton}
              onPress={handleLogout}
              accessible={true}
              accessibilityLabel="Cerrar sesión"
              accessibilityRole="button"
            >
              <Ionicons name="log-out" size={20} color="#fff" />
            </TouchableOpacity>
          </View>
        </View>
      </LinearGradient>

      {/* CONTENT */}
      <View style={styles.content}>
        {(userProfile?.role === 'admin' || userProfile?.role === 'ops') && (
          <TouchableOpacity
            style={styles.opsButton}
            onPress={() => navigation.navigate('AdminOps')}
          >
            <Ionicons name="shield-checkmark" size={20} color="#fff" />
            <Text style={styles.opsButtonText}>Consola Ops / Admin</Text>
          </TouchableOpacity>
        )}

        {(userProfile?.role === 'school_admin' ||
          userProfile?.schoolRole === 'school_admin' ||
          Boolean(userProfile?.schoolId)) && (
          <TouchableOpacity
            style={styles.schoolPortalBtn}
            onPress={() => navigation.navigate('SchoolPortal')}
          >
            <Ionicons name="business" size={20} color="#fff" />
            <Text style={styles.schoolPortalBtnText}>Portal Colegio B2B</Text>
          </TouchableOpacity>
        )}

        <Text style={styles.sectionTitle}>Mis Hijos</Text>

        {children.length === 0 ? (
          <EmptyState
            icon="people-outline"
            title="No tienes hijos registrados"
            message="Agrega a tus hijos para comenzar a realizar el seguimiento de su transporte escolar."
          />
        ) : (
          <FlatList
            data={children}
            keyExtractor={(item, index) => String(item?.id ?? index)}
            style={styles.list}
            contentContainerStyle={styles.listContainer}
            renderItem={({ item }) => <Text>{item?.name ?? 'Hijo/a'}</Text>}
            showsVerticalScrollIndicator={false}
          />
        )}

        {activeMatches.length > 0 && (
          <View style={styles.trackingSection}>
            <Text style={styles.sectionTitle}>Seguimiento en vivo</Text>
            {activeMatches.map((match) => (
              <TouchableOpacity
                key={match.id}
                style={styles.trackingMatch}
                onPress={() => navigation.navigate('TrackingMap', { matchId: match.id })}
                accessible={true}
                accessibilityLabel={`Ver ubicación del emparejamiento ${match.id}`}
                accessibilityRole="button"
              >
                <Ionicons name="navigate-circle-outline" size={28} color="#FF6B35" />
                <View style={styles.trackingMatchText}>
                  <Text style={styles.trackingMatchTitle}>
                    {match.school || match.zone || 'Emparejamiento activo'}
                  </Text>
                  <Text style={styles.trackingMatchSubtitle}>Ver ubicación del conductor</Text>
                </View>
                <Ionicons name="chevron-forward" size={22} color="#888" />
              </TouchableOpacity>
            ))}
          </View>
        )}

        {/* QUICK ACTIONS */}
        <View style={styles.actionsContainer}>
          <TouchableOpacity
            style={styles.actionButton}
            onPress={() => navigation.navigate('PassengerAuthorizations')}
            accessible={true}
            accessibilityLabel="Administrar pasajeros y autorizaciones"
            accessibilityRole="button"
            accessibilityHint="Abrir la gestión de pasajeros y consultar su estado en el servidor"
          >
            <View style={[styles.iconContainer, { backgroundColor: '#FFF3E0' }]}>
              <Ionicons name="people-outline" size={24} color="#EF6C00" />
            </View>
            <Text style={styles.actionText}>Pasajeros</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.actionButton}
            onPress={() => navigation.navigate('ParentRequest')}
            accessible={true}
            accessibilityLabel="Publicar necesidad de transporte"
            accessibilityRole="button"
            accessibilityHint="Abrir pantalla para crear nueva solicitud de transporte"
          >
            <View style={[styles.iconContainer, { backgroundColor: '#E3F2FD' }]}>
              <Ionicons name="add" size={24} color="#2196F3" />
            </View>
            <Text style={styles.actionText}>Publicar Necesidad</Text>
          </TouchableOpacity>

          <TouchableOpacity
            style={styles.actionButton}
            onPress={() => navigation.navigate('Search')}
            accessible={true}
            accessibilityLabel="Buscar conductores disponibles"
            accessibilityRole="button"
            accessibilityHint="Abrir pantalla de búsqueda de conductores"
          >
            <View style={[styles.iconContainer, { backgroundColor: '#E8F5E9' }]}>
              <Ionicons name="search" size={24} color="#4CAF50" />
            </View>
            <Text style={styles.actionText}>Buscar Conductores</Text>
          </TouchableOpacity>
        </View>
      </View>

      {/* BANNER AD - MONETIZACIÓN */}
      <AdBannerComponent
        placement="BANNER_HOME"
        userRole="parent"
        adsDisabled={Boolean(
          userProfile?.isPremium || userProfile?.subscriptionActive || userProfile?.noAds
        )}
      />
    </SafeAreaView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#F5F5F5',
  },
  header: {
    paddingTop: 40,
    paddingBottom: 20,
    paddingHorizontal: 20,
    borderBottomLeftRadius: 20,
    borderBottomRightRadius: 20,
  },
  headerContent: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  headerActions: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
  },
  iconButton: {
    padding: 8,
    backgroundColor: 'rgba(255,255,255,0.2)',
    borderRadius: 20,
  },
  welcomeText: {
    color: '#E3F2FD',
    fontSize: 14,
  },
  stagingBadge: {
    backgroundColor: '#FF9800',
    paddingHorizontal: 6,
    paddingVertical: 2,
    borderRadius: 4,
  },
  stagingBadgeText: {
    color: '#FFF',
    fontSize: 10,
    fontWeight: 'bold',
    letterSpacing: 0.5,
  },
  userName: {
    color: '#fff',
    fontSize: 20,
    fontWeight: 'bold',
  },
  profileButton: {
    padding: 5,
  },
  logoutButton: {
    padding: 8,
    backgroundColor: 'rgba(255,255,255,0.2)',
    borderRadius: 20,
  },
  content: {
    flex: 1,
    padding: 20,
  },
  opsButton: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#1A237E',
    padding: 12,
    borderRadius: 10,
    marginBottom: 12,
    gap: 8,
    elevation: 3,
  },
  opsButtonText: {
    color: '#fff',
    fontWeight: 'bold',
    fontSize: 14,
  },
  schoolPortalBtn: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    backgroundColor: '#0D47A1',
    padding: 12,
    borderRadius: 10,
    marginBottom: 15,
    gap: 8,
    elevation: 3,
  },
  schoolPortalBtnText: {
    color: '#fff',
    fontWeight: 'bold',
    fontSize: 14,
  },
  sectionTitle: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#333',
    marginBottom: 15,
  },
  listContainer: {
    paddingBottom: 20,
  },
  list: {
    flex: 1,
  },
  trackingSection: {
    marginTop: 24,
  },
  trackingMatch: {
    flexDirection: 'row',
    alignItems: 'center',
    backgroundColor: '#fff',
    borderRadius: 12,
    padding: 14,
    marginBottom: 10,
    borderWidth: 1,
    borderColor: '#e5e7eb',
  },
  trackingMatchText: {
    flex: 1,
    marginLeft: 12,
  },
  trackingMatchTitle: {
    color: '#333',
    fontSize: 15,
    fontWeight: '600',
  },
  trackingMatchSubtitle: {
    color: '#777',
    fontSize: 12,
    marginTop: 2,
  },
  actionsContainer: {
    flexDirection: 'row',
    justifyContent: 'space-around',
    marginTop: 20,
    borderTopWidth: 1,
    borderTopColor: '#eee',
    paddingTop: 20,
  },
  actionButton: {
    alignItems: 'center',
  },
  iconContainer: {
    width: 50,
    height: 50,
    borderRadius: 25,
    justifyContent: 'center',
    alignItems: 'center',
    marginBottom: 8,
  },
  actionText: {
    color: '#555',
    fontSize: 12,
  },
});

export default ParentHomeScreen;
