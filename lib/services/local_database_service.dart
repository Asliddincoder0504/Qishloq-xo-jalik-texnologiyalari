import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/local_machine_model.dart';

class LocalDatabaseService {
  Box<LocalMachineModel>? _machineBox;
  
  Future<void> init() async {
    _machineBox = await Hive.openBox<LocalMachineModel>('machines');
    
    // Agar bo'sh bo'lsa, misol ma'lumotlarni qo'shish
    if (_machineBox!.isEmpty) {
      await _addSampleMachines();
    }
  }
  
  Future<void> _addSampleMachines() async {
    const uuid = Uuid();
    final ownerId = 'owner123'; // Test owner ID
    
    final sampleMachines = [
      LocalMachineModel(
        machineId: uuid.v4(),
        ownerId: ownerId,
        name: 'Case IH Traktor',
        type: 'Traktor',
        description: '150 ot kuchli traktor, 2023 yil, to\'liq jihozlangan',
        imagePaths: ['assets/mock_images/tractor1.jpg'],
        pricePerDay: 500000,
        isAvailable: true,
        latitude: 41.2995,
        longitude: 69.2401,
        locationAddress: 'Toshkent viloyati, Chirchiq',
        createdAt: DateTime.now(),
      ),
      LocalMachineModel(
        machineId: uuid.v4(),
        ownerId: ownerId,
        name: 'John Deere Kombayn',
        type: 'Kombayn',
        description: 'Don o\'rish kombayni, 400 ot kuchi',
        imagePaths: ['assets/mock_images/combine1.jpg'],
        pricePerDay: 1200000,
        isAvailable: true,
        latitude: 41.3115,
        longitude: 69.2795,
        locationAddress: 'Toshkent viloyati, Yangiyo\'l',
        createdAt: DateTime.now(),
      ),
      LocalMachineModel(
        machineId: uuid.v4(),
        ownerId: ownerId,
        name: 'Valley Sug\'orish tizimi',
        type: 'Sug\'orish mashinasi',
        description: 'Avtomatik sug\'orish, 800 metr',
        imagePaths: ['assets/mock_images/irrigation1.jpg'],
        pricePerDay: 300000,
        isAvailable: true,
        latitude: 40.9877,
        longitude: 68.6489,
        locationAddress: 'Sirdaryo viloyati, Guliston',
        createdAt: DateTime.now(),
      ),
      LocalMachineModel(
        machineId: uuid.v4(),
        ownerId: ownerId,
        name: 'Lemken Plandor',
        type: 'Plandor',
        description: '8 korpusli plandor, 3 metr kenglik',
        imagePaths: ['assets/mock_images/plow1.jpg'],
        pricePerDay: 250000,
        isAvailable: true,
        latitude: 41.2635,
        longitude: 69.2185,
        locationAddress: 'Toshkent viloyati, O\'rta Chirchiq',
        createdAt: DateTime.now(),
      ),
      LocalMachineModel(
        machineId: uuid.v4(),
        ownerId: ownerId,
        name: 'Kverneland Kultivator',
        type: 'Kultivator',
        description: 'Tuproqqa ishlov berish, 6 metr',
        imagePaths: ['assets/mock_images/cultivator1.jpg'],
        pricePerDay: 200000,
        isAvailable: true,
        latitude: 41.2145,
        longitude: 69.1985,
        locationAddress: 'Toshkent viloyati, Zangiota',
        createdAt: DateTime.now(),
      ),
    ];
    
    for (var machine in sampleMachines) {
      await _machineBox!.put(machine.machineId, machine);
    }
  }
  
  Future<void> addMachine(LocalMachineModel machine) async {
    await _machineBox!.put(machine.machineId, machine);
  }
  
  Future<void> updateMachine(LocalMachineModel machine) async {
    await _machineBox!.put(machine.machineId, machine);
  }
  
  Future<void> deleteMachine(String machineId) async {
    await _machineBox!.delete(machineId);
  }
  
  List<LocalMachineModel> getAllMachines() {
    return _machineBox!.values.toList();
  }
  
  List<LocalMachineModel> getOwnerMachines(String ownerId) {
    return _machineBox!.values.where((m) => m.ownerId == ownerId).toList();
  }
  
  LocalMachineModel? getMachineById(String machineId) {
    return _machineBox!.get(machineId);
  }
  
  Stream<List<LocalMachineModel>> watchAllMachines() {
    return Stream.value(_machineBox!.values.toList());
  }
}