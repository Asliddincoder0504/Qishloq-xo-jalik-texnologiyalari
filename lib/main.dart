import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/local_auth_service.dart';
import 'services/local_storage_service.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/owner/my_machines_screen.dart';
import 'screens/owner/edit_machine_screen.dart';

// Machine class ni import qilish
import 'services/local_storage_service.dart' show Machine;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final authService = LocalAuthService();
  final storageService = LocalStorageService();
  
  await authService.init();
  await storageService.init();
  
  runApp(MyApp(
    authService: authService,
    storageService: storageService,
  ));
}

class MyApp extends StatelessWidget {
  final LocalAuthService authService;
  final LocalStorageService storageService;
  
  const MyApp({
    super.key,
    required this.authService,
    required this.storageService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authService),
        ChangeNotifierProvider.value(value: storageService),
      ],
      child: MaterialApp(
        title: 'Qishloq xo\'jaligi texnikasi',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => Consumer<LocalAuthService>(
            builder: (context, auth, _) {
              if (auth.currentUser == null) {
                return const LoginScreen();
              }
              return const HomeScreen();
            },
          ),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => const HomeScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/my-machines': (context) => const MyMachinesScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/edit-machine') {
            final machine = settings.arguments as Machine;
            return MaterialPageRoute(
              builder: (context) => EditMachineScreen(machine: machine),
            );
          }
          return null;
        },
      ),
    );
  }
}