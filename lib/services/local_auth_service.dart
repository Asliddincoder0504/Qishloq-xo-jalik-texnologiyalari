import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class LocalUser {
  String userId;
  String name;
  String email;
  String phone;
  String userType;
  String password;
  String profileImage;
  DateTime createdAt;

  LocalUser({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.userType,
    required this.password,
    this.profileImage = '',
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'name': name,
    'email': email,
    'phone': phone,
    'userType': userType,
    'password': password,
    'profileImage': profileImage,
    'createdAt': createdAt.toIso8601String(),
  };

  factory LocalUser.fromJson(Map<String, dynamic> json) => LocalUser(
    userId: json['userId'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    userType: json['userType'] ?? 'farmer',
    password: json['password'] ?? '',
    profileImage: json['profileImage'] ?? '',
    createdAt: json['createdAt'] != null 
        ? DateTime.parse(json['createdAt']) 
        : DateTime.now(),
  );
}

class LocalAuthService extends ChangeNotifier {
  LocalUser? _currentUser;
  List<LocalUser> _users = [];
  
  LocalUser? get currentUser => _currentUser;
  
  Future<void> init() async {
    await _loadUsers();
    
    // Agar userlar bo'sh bo'lsa, test userlarini yaratish
    if (_users.isEmpty) {
      await _createTestUsers();
    }
  }
  
  Future<void> _loadUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getStringList('users') ?? [];
      _users = [];
      for (var json in usersJson) {
        try {
          final user = LocalUser.fromJson(jsonDecode(json));
          _users.add(user);
        } catch (e) {
          print('Error parsing user: $e');
        }
      }
    } catch (e) {
      print('Error loading users: $e');
      _users = [];
    }
  }
  
  Future<void> _saveUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = _users.map((user) => jsonEncode(user.toJson())).toList();
      await prefs.setStringList('users', usersJson);
    } catch (e) {
      print('Error saving users: $e');
    }
  }
  
  Future<void> _createTestUsers() async {
    const uuid = Uuid();
    
    // Owner user
    final owner = LocalUser(
      userId: uuid.v4(),
      name: 'Texnika Egasi',
      email: 'owner@example.com',
      phone: '+998901234567',
      userType: 'owner',
      password: '123456',
      createdAt: DateTime.now(),
    );
    _users.add(owner);
    
    // Farmer user
    final farmer = LocalUser(
      userId: uuid.v4(),
      name: 'Fermer',
      email: 'farmer@example.com',
      phone: '+998901234568',
      userType: 'farmer',
      password: '123456',
      createdAt: DateTime.now(),
    );
    _users.add(farmer);
    
    await _saveUsers();
  }
  
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String userType,
  }) async {
    try {
      // Email mavjudligini tekshirish
      LocalUser? existingUser;
      for (var user in _users) {
        if (user.email == email) {
          existingUser = user;
          break;
        }
      }
      
      if (existingUser != null) {
        return false;
      }
      
      const uuid = Uuid();
      final newUser = LocalUser(
        userId: uuid.v4(),
        name: name,
        email: email,
        phone: phone,
        userType: userType,
        password: password,
        createdAt: DateTime.now(),
      );
      
      _users.add(newUser);
      await _saveUsers();
      _currentUser = newUser;
      notifyListeners();
      return true;
    } catch (e) {
      print('Registration error: $e');
      return false;
    }
  }
  
  Future<bool> login(String email, String password) async {
    try {
      LocalUser? foundUser;
      for (var user in _users) {
        if (user.email == email && user.password == password) {
          foundUser = user;
          break;
        }
      }
      
      if (foundUser != null) {
        _currentUser = foundUser;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  Future<void> updateProfileImage(String base64Image) async {
    if (_currentUser != null) {
      final index = _users.indexWhere((u) => u.userId == _currentUser!.userId);
      if (index != -1) {
        _currentUser!.profileImage = base64Image;
        _users[index] = _currentUser!;
        await _saveUsers();
        notifyListeners();
      }
    }
  }
  
  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }
  
  bool isOwner() {
    return _currentUser?.userType == 'owner';
  }
  
  String getCurrentUserId() {
    return _currentUser?.userId ?? '';
  }
}