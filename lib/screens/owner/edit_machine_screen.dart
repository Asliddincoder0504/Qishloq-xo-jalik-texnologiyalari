import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../services/local_auth_service.dart';
import '../../services/local_storage_service.dart';
import '../../widgets/custom_button.dart';

class EditMachineScreen extends StatefulWidget {
  final Machine machine;
  
  const EditMachineScreen({super.key, required this.machine});

  @override
  State<EditMachineScreen> createState() => _EditMachineScreenState();
}

class _EditMachineScreenState extends State<EditMachineScreen> {
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _locationController;
  late TextEditingController _phoneController;
  late String _selectedType;
  late bool _isAvailable;
  Uint8List? _selectedImage;
  bool _isLoading = false;
  
  final List<String> _machineTypes = [
    'Traktor', 'Kombayn', 'Sug\'orish mashinasi', 'Plandor',
    'Kultivator', 'Seyalka', 'O\'g\'it sochish mashinasi',
    'Pichan yig\'ish mashinasi', 'Boshqa'
  ];

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.machine.name);
    _descriptionController = TextEditingController(text: widget.machine.description);
    _priceController = TextEditingController(text: widget.machine.pricePerDay.toString());
    _locationController = TextEditingController(text: widget.machine.locationAddress);
    _phoneController = TextEditingController(text: widget.machine.phoneNumber);
    _selectedType = widget.machine.type;
    _isAvailable = widget.machine.isAvailable;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _locationController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _selectedImage = bytes;
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  Future<void> _updateMachine() async {
    if (_nameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Barcha maydonlarni to\'ldiring')),
      );
      return;
    }
    
    setState(() => _isLoading = true);
    
    try {
      final storageService = Provider.of<LocalStorageService>(context, listen: false);
      
      // Yangilangan machine obyekti
      final updatedMachine = Machine(
        machineId: widget.machine.machineId,
        ownerId: widget.machine.ownerId,
        name: _nameController.text.trim(),
        type: _selectedType,
        description: _descriptionController.text.trim(),
        imageBase64: widget.machine.imageBase64, // Eski rasmlarni saqlash
        pricePerDay: double.parse(_priceController.text.trim()),
        isAvailable: _isAvailable,
        latitude: widget.machine.latitude,
        longitude: widget.machine.longitude,
        locationAddress: _locationController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        createdAt: widget.machine.createdAt,
      );
      
      await storageService.updateMachine(updatedMachine, _selectedImage);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Texnika muvaffaqiyatli yangilandi!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      print('Error updating machine: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Xatolik: ${e.toString()}')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Texnikani tahrirlash'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Rasm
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
                    : widget.machine.imageBase64.isNotEmpty
                        ? Image.memory(
                            base64Decode(widget.machine.imageBase64.first),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.broken_image, size: 50),
                                    Text('Rasm yuklanmadi'),
                                  ],
                                ),
                              );
                            },
                          )
                        : const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate, size: 50),
                                SizedBox(height: 8),
                                Text('Yangi rasm tanlash'),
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
            ),
            const SizedBox(height: 16),
            
            // Texnika turi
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
            ),
            const SizedBox(height: 16),
            
            // Mavjudlik
            SwitchListTile(
              title: const Text('Texnika mavjud'),
              subtitle: Text(_isAvailable ? 'Ijaraga olish mumkin' : 'Hozir band'),
              value: _isAvailable,
              onChanged: (value) {
                setState(() => _isAvailable = value);
              },
              activeColor: Colors.green,
            ),
            
            const SizedBox(height: 32),
            
            CustomButton(
              text: 'Saqlash',
              onPressed: _updateMachine,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}