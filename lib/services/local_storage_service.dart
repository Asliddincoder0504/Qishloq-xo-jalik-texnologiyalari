import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class Machine {
  String machineId;
  String ownerId;
  String name;
  String type;
  String description;
  List<String> imageBase64;  // Base64 formatda saqlaymiz (Web uchun)
  double pricePerDay;
  bool isAvailable;
  double latitude;
  double longitude;
  String locationAddress;
  String phoneNumber;
  DateTime createdAt;

  Machine({
    required this.machineId,
    required this.ownerId,
    required this.name,
    required this.type,
    required this.description,
    required this.imageBase64,
    required this.pricePerDay,
    required this.isAvailable,
    required this.latitude,
    required this.longitude,
    required this.locationAddress,
    required this.phoneNumber,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'machineId': machineId,
    'ownerId': ownerId,
    'name': name,
    'type': type,
    'description': description,
    'imageBase64': imageBase64,
    'pricePerDay': pricePerDay,
    'isAvailable': isAvailable,
    'latitude': latitude,
    'longitude': longitude,
    'locationAddress': locationAddress,
    'phoneNumber': phoneNumber,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Machine.fromJson(Map<String, dynamic> json) => Machine(
    machineId: json['machineId'] ?? '',
    ownerId: json['ownerId'] ?? '',
    name: json['name'] ?? '',
    type: json['type'] ?? '',
    description: json['description'] ?? '',
    imageBase64: json['imageBase64'] != null ? List<String>.from(json['imageBase64']) : [],
    pricePerDay: (json['pricePerDay'] ?? 0).toDouble(),
    isAvailable: json['isAvailable'] ?? true,
    latitude: (json['latitude'] ?? 0).toDouble(),
    longitude: (json['longitude'] ?? 0).toDouble(),
    locationAddress: json['locationAddress'] ?? '',
    phoneNumber: json['phoneNumber'] ?? '',
    createdAt: json['createdAt'] != null 
        ? DateTime.parse(json['createdAt']) 
        : DateTime.now(),
  );
}

class LocalStorageService extends ChangeNotifier {
  List<Machine> _machines = [];
  
  Future<void> init() async {
    await _loadMachines();
    if (_machines.isEmpty) {
      await _addSampleMachines();
    }
    notifyListeners();
  }
  
  Future<void> _loadMachines() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final machinesJson = prefs.getStringList('machines') ?? [];
      _machines = [];
      for (var json in machinesJson) {
        try {
          final machine = Machine.fromJson(jsonDecode(json));
          _machines.add(machine);
        } catch (e) {
          print('Error parsing machine: $e');
        }
      }
      print('Loaded ${_machines.length} machines');
    } catch (e) {
      print('Error loading machines: $e');
      _machines = [];
    }
  }
  
  Future<void> _saveMachines() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final machinesJson = _machines.map((machine) => jsonEncode(machine.toJson())).toList();
      await prefs.setStringList('machines', machinesJson);
      print('Saved ${_machines.length} machines');
    } catch (e) {
      print('Error saving machines: $e');
    }
  }
  
  Future<void> _addSampleMachines() async {
    const uuid = Uuid();
    const ownerId = 'owner123';
    
    final sampleMachines = [
      
    ];
    
    await _saveMachines();
  }
  
  Future<void> addMachine(Machine machine, Uint8List? imageBytes) async {
    print('➕ Adding machine: ${machine.name}');
    
    List<String> base64Images = [];
    if (imageBytes != null) {
      final base64String = base64Encode(imageBytes);
      base64Images.add(base64String);
      print('📷 Image converted to Base64');
    }
    
    final newMachine = Machine(
      machineId: machine.machineId,
      ownerId: machine.ownerId,
      name: machine.name,
      type: machine.type,
      description: machine.description,
      imageBase64: base64Images,
      pricePerDay: machine.pricePerDay,
      isAvailable: machine.isAvailable,
      latitude: machine.latitude,
      longitude: machine.longitude,
      locationAddress: machine.locationAddress,
      phoneNumber: machine.phoneNumber,
      createdAt: machine.createdAt,
    );
    
    _machines.add(newMachine);
    await _saveMachines();
    notifyListeners();
    print('📊 Total machines: ${_machines.length}');
  }
  
  Future<void> updateMachine(Machine machine, Uint8List? newImageBytes) async {
    final index = _machines.indexWhere((m) => m.machineId == machine.machineId);
    if (index != -1) {
      if (newImageBytes != null) {
        final base64String = base64Encode(newImageBytes);
        machine.imageBase64 = [base64String];
      }
      _machines[index] = machine;
      await _saveMachines();
      notifyListeners();
    }
  }
  
  Future<void> deleteMachine(String machineId) async {
    _machines.removeWhere((m) => m.machineId == machineId);
    await _saveMachines();
    notifyListeners();
  }
  
  List<Machine> getAllMachines() {
    return _machines.where((m) => m.isAvailable).toList();
  }
  
  List<Machine> getOwnerMachines(String ownerId) {
    return _machines.where((m) => m.ownerId == ownerId).toList();
  }
  
  Machine? getMachineById(String machineId) {
    try {
      return _machines.firstWhere((m) => m.machineId == machineId);
    } catch (e) {
      return null;
    }
  }
}