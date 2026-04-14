import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/local_auth_service.dart';
import '../../services/local_storage_service.dart';
import '../../widgets/machine_card.dart';
import '../owner/add_machine_screen.dart';
import '../owner/my_machines_screen.dart';
import 'machine_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<LocalAuthService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Qishloq xo\'jaligi texnikasi'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          if (authService.isOwner())
            IconButton(
              icon: const Icon(Icons.build),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyMachinesScreen()),
                );
              },
              tooltip: 'Mening texnikalarim',
            ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () async {
              await authService.logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
          ),
        ],
      ),
      body: Consumer<LocalStorageService>(
        builder: (context, storageService, _) {
          final machines = storageService.getAllMachines();
          
          if (machines.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.agriculture, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Hozircha texnika mavjud emas',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  if (authService.isOwner())
                    Column(
                      children: [
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const AddMachineScreen()),
                            );
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Birinchi texnikani qo\'shing'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          }
          
          return RefreshIndicator(
            onRefresh: () async {
              // Refresh qilish
              storageService.notifyListeners();
              return Future.value();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: machines.length,
              itemBuilder: (context, index) {
                return MachineCard(
                  machine: machines[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MachineDetailScreen(machine: machines[index]),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: authService.isOwner()
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddMachineScreen()),
                );
              },
              backgroundColor: Colors.green,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}