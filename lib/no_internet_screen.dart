import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NoInternetScreen extends StatefulWidget {
  const NoInternetScreen({super.key});

  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0, end: -15).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Stack(
        children: [
          const _BackgroundBlobs(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  _CentralContent(animation: _animation),
                  const Spacer(),
                  const _ActionButtons(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundBlobs extends StatelessWidget {
  const _BackgroundBlobs();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -100,
          left: -100,
          child: _buildBlob(300, 300, const Color(0xFF137fec).withOpacity(0.2)),
        ),
        Positioned(
          bottom: -150,
          right: -150,
          child: _buildBlob(250, 250, const Color(0xFF137fec).withOpacity(0.1)),
        ),
      ],
    );
  }

  Widget _buildBlob(double width, double height, Color color) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _CentralContent extends StatelessWidget {
  final Animation<double> animation;

  const _CentralContent({required this.animation});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, animation.value),
              child: child,
            );
          },
          child: SizedBox(
            width: 280,
            height: 280,
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuDSDAPngWfkIJenSQFPgo_696_Yrz-gwR3EtEQxOXszjI912zWeI_f4xrFbdbqlrZj2L-ioNkWxz6gm4xyaOrqHsHxSoZUFG0QHpAVnsk32Ps-Dk9gc4sz3WHq47Y9EusNJ00qGjXMKLNVMqeBIIIoB9c9CdYXVwmAygE35gkR7TjkDhRV38YpeSPPEooy80x4mObq5pGZxl8wsIt6BNADPWphpXa8n5QNjaq3NXG358XlkH6qrPxy82nsb-DJJxDSDv-EG-xkxZik',
            ),
          ),
        ),
        const SizedBox(height: 32),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
            children: const [
              TextSpan(text: 'Oops! You\'re \n'),
              TextSpan(
                text: 'Offline',
                style: TextStyle(color: Color(0xFF137fec)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'It looks like the internet is taking a nap. Please check your connection to keep managing your money.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.grey[400],
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF137fec),
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(99),
            ),
            shadowColor: const Color(0xFF137fec).withOpacity(0.25),
            elevation: 8,
          ),
          icon: const Icon(Icons.refresh, color: Colors.white),
          label: Text(
            'Try Again',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[800],
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          child: Text(
            'Check Settings',
            style: GoogleFonts.inter(
              color: Colors.grey[300],
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
