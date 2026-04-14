import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {
  await Firebase.initializeApp();
  
  final firestore = FirebaseFirestore.instance;
  
  // Misol texnikalar - ishlaydigan rasm linklari bilan
  final List<Map<String, dynamic>> sampleMachines = [
    {
      'name': 'John Deere 5050E Traktor',
      'type': 'traktor',
      'description': '4x4 traktor, 50 ot kuchi, konditsioner, GPS tizimi. Yangi holatda, texnik xizmat ko\'rsatilgan.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500'
      ],
      'price': 500000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 41.2995,
      'longitude': 69.2401,
      'locationName': 'Toshkent viloyati, Yuqori Chirchiq',
      'ownerId': 'sample_owner_1',
      'ownerName': 'Alisher Farm',
      'rating': 4.8,
      'reviewsCount': 24,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Class Lexion 770 Kombayn',
      'type': 'kombayn',
      'description': '10 metrli baraban, 300 ot kuchi, avtomatik tizim. Professional kombayn, katta maydonlar uchun ideal.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
        'https://images.unsplash.com/photo-1561336313-0bd5e0b27ec8?w=500'
      ],
      'price': 1500000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 40.2995,
      'longitude': 68.2401,
      'locationName': 'Sirdaryo viloyati, Guliston',
      'ownerId': 'sample_owner_2',
      'ownerName': 'Sirdaryo Agro',
      'rating': 4.9,
      'reviewsCount': 18,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Sug\'orish Mashinasi - Valmont 8000',
      'type': 'sugorish',
      'description': '80 metr radius, avtomatik sug\'orish tizimi. Suv tejovchi texnologiya.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1620428268482-cf1851a36764?w=500',
      ],
      'price': 300000,
      'priceUnit': 'hourly',
      'isAvailable': true,
      'latitude': 41.1995,
      'longitude': 69.1401,
      'locationName': 'Toshkent, Sergeli',
      'ownerId': 'sample_owner_1',
      'ownerName': 'Alisher Farm',
      'rating': 4.7,
      'reviewsCount': 12,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'MTZ-82 Belarus Traktor',
      'type': 'traktor',
      'description': '82 ot kuchi, 4 silindrli, dizel. Ishonchli va kuchli traktor.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
      ],
      'price': 400000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 40.8995,
      'longitude': 68.6401,
      'locationName': 'Jizzax viloyati, Zomin',
      'ownerId': 'sample_owner_3',
      'ownerName': 'Zomin Agro Farm',
      'rating': 4.6,
      'reviewsCount': 32,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'New Holland T7.210',
      'type': 'traktor',
      'description': '210 ot kuchi, CVT transmissiya, kabina. Zamonaviy texnologiyalar bilan jihozlangan.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
      ],
      'price': 800000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 41.3995,
      'longitude': 69.5401,
      'locationName': 'Namangan viloyati, Chust',
      'ownerId': 'sample_owner_2',
      'ownerName': 'Sirdaryo Agro',
      'rating': 5.0,
      'reviewsCount': 8,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'John Deere S760 Kombayn',
      'type': 'kombayn',
      'description': '12 metrli baraban, 400 ot kuchi. Eng yuqori samaradorlik.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1561336313-0bd5e0b27ec8?w=500',
      ],
      'price': 2000000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 40.6995,
      'longitude': 67.8401,
      'locationName': 'Samarqand, Payariq',
      'ownerId': 'sample_owner_4',
      'ownerName': 'Samarqand Agro',
      'rating': 4.9,
      'reviewsCount': 15,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Pilini Oziqlantirish Kombayni',
      'type': 'kombayn',
      'description': 'Chopilgan makkajo\'xori yig\'ish uchun. Yuqori unumdorlik.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1561336313-0bd5e0b27ec8?w=500',
      ],
      'price': 1200000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 40.9995,
      'longitude': 68.9401,
      'locationName': 'Toshkent, Yangiyo\'l',
      'ownerId': 'sample_owner_3',
      'ownerName': 'Zomin Agro Farm',
      'rating': 4.5,
      'reviewsCount': 10,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'K-744R Traktor (Kirovets)',
      'type': 'traktor',
      'description': '300 ot kuchi, g\'ildirakli, kuchli. Og\'ir ishlar uchun mo\'ljallangan.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
      ],
      'price': 1000000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 41.7995,
      'longitude': 68.8401,
      'locationName': 'Qashqadaryo, Qarshi',
      'ownerId': 'sample_owner_1',
      'ownerName': 'Alisher Farm',
      'rating': 4.8,
      'reviewsCount': 20,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Paxta Terish Mashinasi',
      'type': 'other',
      'description': '4 qatorli, paxta terish mashinasi. Avtomatik tizim.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
      ],
      'price': 1800000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 40.5995,
      'longitude': 68.4401,
      'locationName': 'Surxondaryo, Termiz',
      'ownerId': 'sample_owner_2',
      'ownerName': 'Sirdaryo Agro',
      'rating': 4.7,
      'reviewsCount': 14,
      'createdAt': FieldValue.serverTimestamp(),
    },
    {
      'name': 'Kartoshka Ekish Mashinasi',
      'type': 'other',
      'description': '4 qatorli, avtomatik ekish tizimi. Tez va aniq ekish.',
      'imageUrls': [
        'https://images.unsplash.com/photo-1597843784250-4c0b7f3f5b8f?w=500',
      ],
      'price': 350000,
      'priceUnit': 'daily',
      'isAvailable': true,
      'latitude': 41.0995,
      'longitude': 69.0401,
      'locationName': 'Farg\'ona, Marg\'ilon',
      'ownerId': 'sample_owner_4',
      'ownerName': 'Samarqand Agro',
      'rating': 4.6,
      'reviewsCount': 9,
      'createdAt': FieldValue.serverTimestamp(),
    },
  ];

  print('Ma\'lumotlar yuklanmoqda...');
  
  for (var machine in sampleMachines) {
    try {
      await firestore.collection('machines').add(machine);
      print('✅ Qo\'shildi: ${machine['name']}');
    } catch (e) {
      print('❌ Xato: ${machine['name']} - $e');
    }
  }
  
  print('\n✨ 10 ta texnika ma\'lumotlari muvaffaqiyatli yuklandi!');
}