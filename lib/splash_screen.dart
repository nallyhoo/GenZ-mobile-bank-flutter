import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final Animation<Offset> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0.0, -0.02),
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));

    // Simulate loading and navigate away
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        context.go('/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Stack(
        children: [
          const _BackgroundEffects(),
          SafeArea(
            child: Column(
              children: [
                const Spacer(),
                _buildLogoContent(),
                const Spacer(),
                _buildBottomControls(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoContent() {
    return SlideTransition(
      position: _floatAnimation,
      child: Column(
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2d3748), Color(0xFF101922)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey[800]!.withOpacity(0.5)),
              boxShadow: const [
                BoxShadow(color: Color(0xFF137fec), blurRadius: 40, spreadRadius: -10)
              ],
            ),
            child: const Icon(Icons.account_balance_wallet, color: Color(0xFF137fec), size: 50),
          ),
          const SizedBox(height: 24),
          RichText(
            text: TextSpan(
              style: GoogleFonts.manrope(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white),
              children: const <TextSpan>[
                TextSpan(text: 'GenZ '),
                TextSpan(text: 'Bank', style: TextStyle(color: Color(0xFF137fec))),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Future of Banking in Cambodia',
            style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14, letterSpacing: 1),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Column(
      children: [
        _buildLoadingIndicator(),
        const SizedBox(height: 32),
        _buildLanguageSwitcher(),
        const SizedBox(height: 32),
        Text(
          'v2.4.0 (Build 302)',
          style: GoogleFonts.sourceCodePro(color: Colors.grey[700], fontSize: 10),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 140,
      child: Column(
        children: [
          LinearProgressIndicator(
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF137fec)),
            backgroundColor: Colors.grey[800],
          ),
          const SizedBox(height: 8),
          Text(
            'LOADING',
            style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 10, letterSpacing: 2),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSwitcher() {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[800]!.withOpacity(0.5),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.grey[700]!.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildLangButton('English', true, true),
          ),
          Expanded(
            child: _buildLangButton('ខ្មែរ', false, false),
          ),
        ],
      ),
    );
  }

  Widget _buildLangButton(String text, bool isSelected, bool isEnglish) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF137fec) : Colors.transparent,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: (isEnglish
                ? GoogleFonts.manrope(fontWeight: FontWeight.bold)
                : GoogleFonts.notoSansKhmer(fontWeight: FontWeight.bold))
            .copyWith(color: isSelected ? Colors.white : Colors.grey[400]),
      ),
    );
  }
}

class _BackgroundEffects extends StatelessWidget {
  const _BackgroundEffects();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.5),
              colors: [
                Color.fromRGBO(19, 127, 236, 0.25),
                Color.fromRGBO(0, 212, 255, 0.1),
                Color.fromRGBO(255, 0, 212, 0.05),
                Colors.transparent
              ],
              stops: [0, 0.25, 0.5, 0.7],
            ),
          ),
        ),
        Positioned(
          top: -100,
          left: -100,
          child: _buildGlowOrb(const Color(0xFF00d4ff), 200),
        ),
        Positioned(
          bottom: -100,
          right: -100,
          child: _buildGlowOrb(const Color(0xFFff00d4), 200),
        ),
      ],
    );
  }

  Widget _buildGlowOrb(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.1),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.1), blurRadius: 120, spreadRadius: 60),
        ],
      ),
    );
  }
}
