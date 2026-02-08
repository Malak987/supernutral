// lib/presentation/screens/character_details_screen.dart

import 'package:flutter/material.dart';
import 'package:super_natural/data_layer/models/show_cast.dart';
import 'package:flutter/material.dart';
// import 'path/to/show_cast_model.dart';
import 'package:flutter/material.dart';
import 'package:super_natural/data_layer/models/show_cast.dart';

class CharacterDetailsScreen extends StatelessWidget {
  final ShowCast character;

  const CharacterDetailsScreen({Key? key, required this.character})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505), // أسود فخيم
      body: CustomScrollView(
        slivers: [
          // الجزء العلوي: صورة الممثل بملء الشاشة
          SliverAppBar(
            expandedHeight: 450,
            pinned: true,
            backgroundColor: Colors.black,
            leading: CircleAvatar(
              backgroundColor: Colors.black54,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: character.person.id, // نفس التاج اللي في الشاشة اللي فاتت
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      character.person.image.original,
                      fit: BoxFit.cover,
                    ),
                    // تدرج ظل سفلي عشان الكلام يظهر
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.center,
                          colors: [Color(0xFF050505), Colors.transparent],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // محتوى البيانات
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // اسم الشخصية (العنوان الرئيسي)
                  Text(
                    character.character.name.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                      fontFamily: 'serif',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.person_outline, color: Colors.redAccent, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        "Played by: ${character.person.name}",
                        style: TextStyle(color: Colors.grey[400], fontSize: 16, letterSpacing: 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // كروت المعلومات
                  _buildInfoCard(
                    title: "HUNTER STATUS",
                    value: "Active Agent",
                    icon: Icons.verified_user,
                    accentColor: Colors.amberAccent,
                  ),
                  _buildInfoCard(
                    title: "BORN ON",
                    value: character.person.birthday ?? "Unknown",
                    icon: Icons.cake,
                    accentColor: Colors.redAccent,
                  ),
                  _buildInfoCard(
                    title: "COUNTRY",
                    value: character.person.name ?? "USA",
                    icon: Icons.location_on,
                    accentColor: Colors.blueAccent,
                  ),

                  const SizedBox(height: 30),

                  // قسم "About the Actor"
                  const Text(
                    "ACTOR BRIEF",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "This character is part of the Winchester's journey. Portrayed by the talented ${character.person.name}, they played a crucial role in the fight against supernatural forces.",
                    style: TextStyle(color: Colors.grey[500], height: 1.6, fontSize: 15),
                  ),

                  const SizedBox(height: 50),

                  // زر العودة بستايل درامي
                  Center(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.redAccent),
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      ),
                      child: const Text(
                        "RETURN TO THE HUNT",
                        style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت لبناء كروت المعلومات بستايل غامق احترافي
  Widget _buildInfoCard({required String title, required String value, required IconData icon, required Color accentColor}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF151515),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: accentColor, size: 24),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}