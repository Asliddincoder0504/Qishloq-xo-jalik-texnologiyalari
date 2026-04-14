import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/local_auth_service.dart';
import '../../services/local_storage_service.dart';
import '../../widgets/machine_card.dart';
import 'add_machine_screen.dart';
import 'edit_machine_screen.dart';

class MyMachinesScreen extends StatefulWidget {
  const MyMachinesScreen({super.key});

  @override
  State<MyMachinesScreen> createState() => _MyMachinesScreenState();
}

class _MyMachinesScreenState extends State<MyMachinesScreen> {
  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<LocalAuthService>(context);
    final storageService = Provider.of<LocalStorageService>(context);
    final myMachines = storageService.getOwnerMachines(authService.getCurrentUserId());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mening texnikalarim'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddMachineScreen()),
              ).then((_) {
                setState(() {});
              });
            },
          ),
        ],
      ),
      body: myMachines.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.agriculture, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Hali texnika qo\'shilmagan',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AddMachineScreen()),
                      ).then((_) {
                        setState(() {});
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Yangi texnika qo\'shish'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: myMachines.length,
              itemBuilder: (context, index) {
                final machine = myMachines[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  child: Column(
                    children: [
                      MachineCard(
                        machine: machine,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditMachineScreen(machine: machine),
                            ),
                          ).then((_) {
                            setState(() {});
                          });
                        },
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: TextButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => EditMachineScreen(machine: machine),
                                    ),
                                  ).then((_) {
                                    setState(() {});
                                  });
                                },
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                label: const Text('Tahrirlash'),
                              ),
                            ),
                            const VerticalDivider(),
                            Expanded(
                              child: TextButton.icon(
                                onPressed: () async {
                                  bool? confirm = await showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('O\'chirish'),
                                      content: Text('"${machine.name}" ni o\'chirmoqchimisiz?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, false),
                                          child: const Text('Bekor qilish'),
                                        ),
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, true),
                                          style: TextButton.styleFrom(
                                            foregroundColor: Colors.red,
                                          ),
                                          child: const Text('O\'chirish'),
                                        ),
                                      ],
                                    ),
                                  );
                                  
                                  if (confirm == true) {
                                    await storageService.deleteMachine(machine.machineId);
                                    setState(() {});
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Texnika o\'chirildi')),
                                    );
                                  }
                                },
                                icon: const Icon(Icons.delete, color: Colors.red),
                                label: const Text('O\'chirish'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}