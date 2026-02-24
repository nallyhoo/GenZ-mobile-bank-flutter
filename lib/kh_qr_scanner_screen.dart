import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class KhQrScannerScreen extends StatefulWidget {
  const KhQrScannerScreen({super.key});

  @override
  State<KhQrScannerScreen> createState() => _KhQrScannerScreenState();
}

class _KhQrScannerScreenState extends State<KhQrScannerScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);

    return Scaffold(
      body: Stack(
        children: [
          // Camera View Simulator
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuD7VWipLkg6vOEu_LGpDclldyoydFnsYSItXe-SW-tD5VWvfm8Tneqcc5mAQzgpzV9QAb1zfp2NhxfldpCG3rIX2VpwlnDDo8du83oBTUxTQTz9jO-d5m7Ny9Zbe9_fhfT9H4YYc1VjphdZ3jOsFeW4iY1jhfNX-BbsATdhJqyewUkNl_aJcAzpLyHVv3BJFgUbX20rtrs5N6wTxWi_u82Gvw78cuewqaM24_-N1cRBkOqr-gCswfQ01Obo7NjsxOyTwQK3_QbjmVU'),
                fit: BoxFit.cover,
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: Container(
                color: Colors.black.withOpacity(0.6),
              ),
            ),
          ),

          // Top Navigation
          const _TopNavigation(),

          // Scanning Area
          _ScanningArea(animationController: _animationController),

          // Bottom Controls
          const _BottomControls(),
        ],
      ),
    );
  }
}

class _TopNavigation extends StatelessWidget {
  const _TopNavigation();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Scan to Pay', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _ScanningArea extends StatelessWidget {
  final AnimationController animationController;

  const _ScanningArea({required this.animationController});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.qr_code_scanner, color: primaryColor, size: 20),
                const SizedBox(width: 8),
                Text('Align KHQR within the frame', style: GoogleFonts.manrope(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 288,
            height: 288,
            child: CustomPaint(
              painter: _ScannerPainter(animationController),
              child: Container(),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Scan any KHQR or standard QR code to pay instantly.',
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(color: Colors.white.withOpacity(0.7), fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _ScannerPainter extends CustomPainter {
  final Animation<double> animation;

  _ScannerPainter(this.animation) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    const primaryColor = Color(0xFF137fec);
    final Paint borderPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final Paint cornerPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final RRect frameRRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(24),
    );
    canvas.drawRRect(frameRRect, borderPaint);

    const cornerLength = 32.0;
    const cornerRadius = Radius.circular(8);
    // Top Left
    canvas.drawPath(
      Path()
        ..moveTo(0, cornerLength)
        ..lineTo(0, cornerRadius.y)
        ..arcToPoint(const Offset(cornerRadius.x, 0), radius: cornerRadius)
        ..lineTo(cornerLength, 0),
      cornerPaint,
    );
    // Top Right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - cornerLength, 0)
        ..lineTo(size.width - cornerRadius.x, 0)
        ..arcToPoint(Offset(size.width, cornerRadius.y), radius: cornerRadius)
        ..lineTo(size.width, cornerLength),
      cornerPaint,
    );
    // Bottom Left
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - cornerLength)
        ..lineTo(0, size.height - cornerRadius.y)
        ..arcToPoint(Offset(cornerRadius.x, size.height), radius: cornerRadius)
        ..lineTo(cornerLength, size.height),
      cornerPaint,
    );
    // Bottom Right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - cornerLength, size.height)
        ..lineTo(size.width - cornerRadius.x, size.height)
        ..arcToPoint(Offset(size.width, size.height - cornerRadius.y), radius: cornerRadius)
        ..lineTo(size.width, size.height - cornerLength),
      cornerPaint,
    );

    // Scanner Line
    final double scanPosition = animation.value * size.height;
    final Paint linePaint = Paint()
      ..color = primaryColor
      ..strokeWidth = 2
      ..shader = LinearGradient(
        colors: [primaryColor.withOpacity(0), primaryColor, primaryColor.withOpacity(0)],
      ).createShader(Rect.fromLTWH(0, scanPosition, size.width, 2));
    canvas.drawLine(Offset(0, scanPosition), Offset(size.width, scanPosition), linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}



class _BottomControls extends StatefulWidget {
  const _BottomControls();

  @override
  State<_BottomControls> createState() => _BottomControlsState();
}

class _BottomControlsState extends State<_BottomControls> {
  int _selectedMode = 0;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black,
              Colors.black.withOpacity(0.8),
              Colors.transparent,
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ControlButton(icon: Icons.photo_library, label: 'Upload', onTap: () {}),
                const SizedBox(width: 48),
                _ControlButton(icon: Icons.flashlight_on, label: 'Flash', onTap: () {}),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: 256,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _ModeButton(
                      label: 'Scan',
                      isSelected: _selectedMode == 0,
                      onTap: () => setState(() => _selectedMode = 0),
                    ),
                  ),
                  Expanded(
                    child: _ModeButton(
                      label: 'My QR',
                      isSelected: _selectedMode == 1,
                      onTap: () => setState(() => _selectedMode = 1),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(label, style: GoogleFonts.manrope(color: Colors.white.withOpacity(0.8), fontSize: 12)),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ModeButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.manrope(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
