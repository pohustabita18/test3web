import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// Importuri Rute (folosind numele proiectului tău: test3web)
import 'package:test3web/routes/app_routes.dart';
import 'package:test3web/routes/route_generator.dart';

// Importuri Providers
import 'package:test3web/providers/auth_provider.dart';
import 'package:test3web/providers/campaign_provider.dart';
import 'package:test3web/providers/application_provider.dart';

import 'services/notification_service.dart';

void main() async {
  // Asigură inițializarea corectă a widget-urilor Flutter înainte de Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Inițializarea manuală Firebase pentru Web cu datele tale din index.html
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBYZnizdUwFoiuVoukEnmv4TvVEP28yuSM",
      authDomain: "aplicatie-flutter-web.firebaseapp.com",
      projectId: "aplicatie-flutter-web",
      storageBucket: "aplicatie-flutter-web.firebasestorage.app",
      messagingSenderId: "833489395381",
      appId: "1:833489395381:web:783aec86a082f68920e8fc",
      measurementId: "G-P2JLSXWJMG",
    ),
  );
  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Învelim aplicația în MultiProvider pentru a face stările accesibile global
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CampaignProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
      ],
      child: MaterialApp(
        title: 'NetCreator Marketplace',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6200EE)),
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.white,
        ),
        // Definim ruta inițială (Landing Screen) și generatorul de rute
        initialRoute: AppRoutes.landing,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
