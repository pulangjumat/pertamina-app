import 'package:flutter/material.dart';
import 'dart:async';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Aktifkan lagi kalau sudah siap pindah ke home
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // ukuran layar saat ini (termasuk fold yg tinggi/lebar)
          final maxW = constraints.maxWidth;
          final maxH = constraints.maxHeight;

          // lebar logo responsif, tapi dibatasi min & max
          final logoWidth = maxW * 0.6; // 60% lebar layar
          final clampedLogoWidth = logoWidth.clamp(
            140.0,
            280.0,
          ); // tidak terlalu kecil / besar

          // jarak antara logo dan loading, proporsional terhadap tinggi layar
          final spacing = (maxH * 0.12).clamp(40.0, 220.0);

          return Container(
            width: double.infinity,
            height: double.infinity,

            // === BACKGROUND GRADIENT ===
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFB1DAFA), Colors.white],
              ),
            ),

            child: Stack(
              children: [
                // === LOGO + LOADING ANIMATION (CENTER) ===
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/images/logo.png",
                        width: clampedLogoWidth,
                      ),

                      SizedBox(height: spacing),

                      LoadingAnimationWidget.fourRotatingDots(
                        color: const Color(0xFF78A6C9),
                        size: 30,
                      ),
                    ],
                  ),
                ),

                // === TEXT BAWAH (POPPINS) + SAFE AREA (BIAR GA KETUTUP NAVBAR / HINGE) ===
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SafeArea(
                    minimum: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      "by projectkita 2025",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.black.withOpacity(0.45),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
