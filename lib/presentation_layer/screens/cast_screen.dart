// lib/presentation/screens/cast_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_natural/data_layer/models/show_cast.dart';

import '../../business__logic_layer/cast_cubit.dart';

import 'character_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../business__logic_layer/cast_cubit.dart';
import '../../data_layer/models/show_cast.dart';
import 'character_details_screen.dart';

class CastScreen extends StatelessWidget {
  const CastScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), // أسود عميق جداً
      body: BlocBuilder<CastCubit, CastState>(
        builder: (context, state) {
          if (state is CastInitial) {
            return _buildInitialUI(context);
          } else if (state is CastLoading) {
            return _buildLoadingUI();
          } else if (state is CastLoaded) {
            return _buildCastContent(context, state.cast);
          } else if (state is CastError) {
            return _buildErrorUI(context, state.message);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  // واجهة البداية - زر دخول "الصيادين"
  Widget _buildInitialUI(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://images.alphacoders.com/165/165303.jpg'), // صورة خلفية Impala مثلاً
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.6), BlendMode.darken),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "SAVING PEOPLE\nHUNTING THINGS",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
              fontFamily: 'serif',
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => context.read<CastCubit>().loadCast(3),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B0000), // أحمر غامق (دموي)
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: const BeveledRectangleBorder(), // حواف حادة تعطي طابع قديم
            ),
            child: const Text("JOIN THE HUNT", style: TextStyle(fontSize: 18, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // واجهة التحميل بصوت المسلسل (تخيلياً)
  Widget _buildLoadingUI() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: Colors.redAccent),
          const SizedBox(height: 20),
          Text(
            "Loading the Journal...",
            style: TextStyle(color: Colors.grey[400], letterSpacing: 2),
          ),
        ],
      ),
    );
  }

  // الواجهة الرئيسية الفشيخة
  Widget _buildCastContent(BuildContext context, List<ShowCast> cast) {
    final winchesters = cast.take(2).toList(); // أول اتنين (سام ودين غالباً)
    final others = cast.skip(2).toList(); // باقي الطاقم

    return CustomScrollView(
      slivers: [
        // AppBar احترافي يتلاشى عند السحب
        SliverAppBar(
          expandedHeight: 120,
          floating: false,
          pinned: true,
          backgroundColor: Colors.black,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text("SUPERNATURAL CAST",
                style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.w900, letterSpacing: 2)),
            centerTitle: true,
          ),
        ),

        // قسم الأبطال (Winchesters) - صور كبيرة جداً
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: winchesters.map((hero) => Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailsScreen(character: hero))),
                  child: Container(
                    height: 350, // طول الصورة كبير
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.amberAccent.withOpacity(0.5), width: 1),
                      image: DecorationImage(
                        image: NetworkImage(hero.person.image.original),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(color: Colors.redAccent.withOpacity(0.2), blurRadius: 15, spreadRadius: 2)
                      ],
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black.withOpacity(0.9), Colors.transparent],
                        ),
                      ),
                      alignment: Alignment.bottomCenter,
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(hero.character.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(hero.person.name, style: const TextStyle(color: Colors.amberAccent, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ),
              )).toList(),
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Text("OTHER HUNTERS & DEMONS",
                style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          ),
        ),

        // باقي الطاقم بتصميم كروت أفقية مميزة
        SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, index) {
              final member = others[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(12),
                  border: Border(left: BorderSide(color: Colors.redAccent.shade700, width: 4)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: Hero(
                    tag: member.person.id,
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: NetworkImage(member.person.image.original),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  title: Text(member.character.name,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  subtitle: Text("Played by: ${member.person.name}",
                      style: const TextStyle(color: Colors.grey)),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.amberAccent, size: 18),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => CharacterDetailsScreen(character: member)));
                  },
                ),
              );
            },
            childCount: others.length,
          ),
        ),
      ],
    );
  }

  // واجهة الخطأ
  Widget _buildErrorUI(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.warning_amber_rounded, size: 80, color: Colors.redAccent),
          const SizedBox(height: 16),
          const Text("The demons blocked the signal!", style: TextStyle(color: Colors.white, fontSize: 20)),
          Text(message, style: const TextStyle(color: Colors.grey)),
          TextButton(onPressed: () => context.read<CastCubit>().loadCast(3), child: const Text("TRY AGAIN", style: TextStyle(color: Colors.redAccent))),
        ],
      ),
    );
  }
}
