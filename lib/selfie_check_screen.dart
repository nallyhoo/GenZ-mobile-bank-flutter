import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelfieCheckScreen extends StatelessWidget {
  const SelfieCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            const _Progress(),
            const SizedBox(height: 32),
            const _Instructions(),
            const Expanded(
              child: _CameraViewfinder(),
            ),
            const _CaptureControls(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {},
          ),
          const Expanded(
            child: Text(
              'Identity Verification',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 48), // Spacer
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Selfie Check',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              Text(
                'Step 2 of 3',
                style: GoogleFonts.inter(
                  color: const Color(0xFF137fec),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: 0.66,
              backgroundColor: Colors.grey[800],
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF137fec)),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}

class _Instructions extends StatelessWidget {
  const _Instructions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Text(
            'Center your face in the circle',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please blink or smile to verify',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.grey[400],
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraViewfinder extends StatelessWidget {
  const _CameraViewfinder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF137fec), width: 4),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF137fec).withOpacity(0.3),
                  blurRadius: 40,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                color: Colors.grey[800],
                child: const Icon(
                  Icons.person,
                  color: Colors.grey,
                  size: 150,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 320,
            height: 320,
            child: CustomPaint(
              painter: _CornerBracketsPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CornerBracketsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF137fec)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    const cornerLength = 24.0;
    const radius = Radius.circular(8);

    // Top-left
    canvas.drawRRect(
        RRect.fromRectAndCorners(const Rect.fromLTWH(0, 0, cornerLength, cornerLength),
            topLeft: radius),
        paint);
    // Top-right
    canvas.drawRRect(
        RRect.fromRectAndCorners(
            Rect.fromLTWH(size.width - cornerLength, 0, cornerLength, cornerLength),
            topRight: radius),
        paint);
    // Bottom-left
    canvas.drawRRect(
        RRect.fromRectAndCorners(
            Rect.fromLTWH(0, size.height - cornerLength, cornerLength, cornerLength),
            bottomLeft: radius),
        paint);
    // Bottom-right
    canvas.drawRRect(
        RRect.fromRectAndCorners(
            Rect.fromLTWH(size.width - cornerLength, size.height - cornerLength,
                cornerLength, cornerLength),
            bottomRight: radius),
        paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _CaptureControls extends StatelessWidget {
  const _CaptureControls();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildControlButton(icon: Icons.image),
              _buildCaptureButton(),
              _buildControlButton(icon: Icons.sync),
            ],
          ),
          const SizedBox(height: 24),
          const _TipCard(),
        ],
      ),
    );
  }

  Widget _buildControlButton({required IconData icon}) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: Colors.grey[800],
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }

  Widget _buildCaptureButton() {
    return CircleAvatar(
      radius: 40,
      backgroundColor: const Color(0xFF137fec),
      child: const Icon(Icons.photo_camera, color: Colors.white, size: 40),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF137fec).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF137fec).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb, color: Color(0xFF137fec), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Make sure you are in a well-lit area and remove any glasses or hats.',
              style: GoogleFonts.inter(
                color: Colors.grey[300],
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
