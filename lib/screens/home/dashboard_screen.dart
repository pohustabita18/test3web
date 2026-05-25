import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';

// Componente UI interschimbabile
import '../../widgets/navbar.dart';
import '../../widgets/sidebar.dart';
import '../../widgets/stats_card.dart';

// Pagini Brand
import '../brand/brand_profile_screen.dart';
import '../brand/create_campaign_screen.dart';
import '../brand/my_campaigns_screen.dart';

// Pagini Creator
import '../creator/campaigns_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: const Navbar(),
      body: Row(
        children: [
          // 1. Sidebar adaptat dinamic pe bază de Rol
          Sidebar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            destinations: user.role == UserRole.brand
                ? const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard),
                      label: Text('Statistici'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.add_box),
                      label: Text('Lansează Campanie'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.list_alt),
                      label: Text('Campaniile Mele'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person),
                      label: Text('Profil Companie'),
                    ),
                  ]
                : const [
                    NavigationRailDestination(
                      icon: Icon(Icons.dashboard),
                      label: Text('Statistici'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.search),
                      label: Text('Caută Campanii'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.person),
                      label: Text('Profilul Meu'),
                    ),
                  ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // 2. Conținutul principal din dreapta Sidebar-ului
          Expanded(child: _buildMainContent(user.role)),
        ],
      ),
    );
  }

  Widget _buildMainContent(UserRole role) {
    if (role == UserRole.brand) {
      switch (_selectedIndex) {
        case 0:
          return const BrandStatsOverview();
        case 1:
          return const CreateCampaignScreen();
        case 2:
          return const MyCampaignsScreen();
        case 3:
          return const BrandProfileScreen();
        default:
          return const Center(child: Text('Pagina curentă nu există.'));
      }
    } else {
      switch (_selectedIndex) {
        case 0:
          return const CreatorStatsOverview();
        case 1:
          return const CampaignsScreen();
        case 2:
          return const Center(
            child: Text('Profil Creator - Secțiune în dezvoltare.'),
          );
        default:
          return const Center(child: Text('Pagina curentă nu există.'));
      }
    }
  }
}

// --- SUB-WIDGET PENTRU VIZUALIZARE STATISTICI BRAND (VARIANTA WEB OPTIMIZATĂ) ---
class BrandStatsOverview extends StatelessWidget {
  const BrandStatsOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Panou de Control Brand',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          // Folosim Wrap în loc de GridView pentru stabilitate maximă pe Web
          Wrap(
            spacing: 16, // Spațiul pe orizontală între carduri
            runSpacing:
                16, // Spațiul pe verticală când cardurile trec pe rândul următor
            children: const [
              SizedBox(
                width: 300, // Îi dăm o lățime fixă fiecărui card pe web
                child: StatsCard(
                  title: 'Campanii Active',
                  value: '3',
                  icon: Icons.bolt,
                  color: Colors.blue,
                ),
              ),
              SizedBox(
                width: 300,
                child: StatsCard(
                  title: 'Cereri Primite',
                  value: '14',
                  icon: Icons.people,
                  color: Colors.orange,
                ),
              ),
              SizedBox(
                width: 300,
                child: StatsCard(
                  title: 'Buget Investit',
                  value: '1.250 €',
                  icon: Icons.euro,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- SUB-WIDGET PENTRU VIZUALIZARE STATISTICI CREATOR (VARIANTA WEB OPTIMIZATĂ) ---
class CreatorStatsOverview extends StatelessWidget {
  const CreatorStatsOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Panou de Control Creator',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          // Folosim Wrap în loc de GridView pentru stabilitate maximă pe Web
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: const [
              SizedBox(
                width: 300,
                child: StatsCard(
                  title: 'Aplicații Trimise',
                  value: '8',
                  icon: Icons.send,
                  color: Colors.purple,
                ),
              ),
              SizedBox(
                width: 300,
                child: StatsCard(
                  title: 'Colaborări Active',
                  value: '2',
                  icon: Icons.star,
                  color: Colors.amber,
                ),
              ),
              SizedBox(
                width: 300,
                child: StatsCard(
                  title: 'Venituri Estimate',
                  value: '450 €',
                  icon: Icons.payments,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
