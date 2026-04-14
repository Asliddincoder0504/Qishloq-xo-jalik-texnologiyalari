import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../services/local_auth_service.dart';
import '../../services/local_storage_service.dart';
import '../../widgets/custom_button.dart';

class AddMachineScreen extends StatefulWidget {
  const AddMachineScreen({super.key});

  @override
  State<AddMachineScreen> createState() => _AddMachineScreenState();
}

class _AddMachineScreenState extends State<AddMachineScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedType = 'Traktor';
  Uint8List? _selectedImage;
  bool _isLoading = false;
  
  final List<String> _machineTypes = [
    'Traktor', 'Kombayn', 'Sug\'orish mashinasi', 'Plandor',
    'Kultivator', 'Seyalka', 'O\'g\'it sochish mashinasi',
    'Pichan yig\'ish mashinasi', 'Boshqa'
  ];

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _selectedImage = bytes;
        });
        print('📷 Image selected');
      }
    } catch (e) {
      print('Error picking image: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Rasm tanlashda xatolik: $e')),
      );
    }
  }

  Future<void> _saveMachine() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Iltimos, rasm tanlang!')),
        );
        return;
      }
      
      setState(() => _isLoading = true);
      
      try {
        final authService = Provider.of<LocalAuthService>(context, listen: false);
        final storageService = Provider.of<LocalStorageService>(context, listen: false);
        const uuid = Uuid();
        
        final currentUserId = authService.getCurrentUserId();
        print('Current User ID: $currentUserId');
        
        final machine = Machine(
          machineId: uuid.v4(),
          ownerId: currentUserId,
          name: _nameController.text.trim(),
          type: _selectedType,
          description: _descriptionController.text.trim(),
          imageBase64: [], // Base64 rasm keyin qo'shiladi
          pricePerDay: double.parse(_priceController.text.trim()),
          isAvailable: true,
          latitude: 41.2995,
          longitude: 69.2401,
          locationAddress: _locationController.text.trim(),
          phoneNumber: _phoneController.text.trim(),
          createdAt: DateTime.now(),
        );
        
        // Save machine with image
        await storageService.addMachine(machine, _selectedImage);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('✅ Texnika muvaffaqiyatli qo\'shildi!')),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        print('Error saving machine: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('❌ Xatolik: ${e.toString()}')),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yangi texnika qo\'shish'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Rasm tanlash
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[100],
                  ),
                  child: _selectedImage != null
                      ? Image.memory(_selectedImage!, fit: BoxFit.cover)
                      : const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate, size: 50, color: Colors.grey),
                              SizedBox(height: 8),
                              Text('Rasm tanlash uchun bosing'),
                            ],
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Texnika nomi
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Texnika nomi',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.agriculture),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Iltimos, texnika nomini kiriting';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Turi
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Texnika turi',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: _machineTypes.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _selectedType = value);
                },
              ),
              const SizedBox(height: 16),
              
              // Tavsif
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Batafsil tavsif',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Iltimos, tavsif kiriting';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Narx
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Narx (so\'m/kun)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Iltimos, narx kiriting';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Joylashuv
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Joylashuv',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Iltimos, joylashuvni kiriting';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Telefon raqami
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Telefon raqami',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                  hintText: '+998 90 123 45 67',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Iltimos, telefon raqamini kiriting';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              
              CustomButton(
                text: 'Saqlash',
                onPressed: _saveMachine,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}