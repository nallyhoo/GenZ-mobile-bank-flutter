
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const primaryDarkColor = Color(0xFF0f65bd);
    const backgroundColorDark = Color(0xFF101922);
    const surfaceDarkColor = Color(0xFF1a2632);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      body: SafeArea(
        child: Stack(
          children: [
            // Ambient Background Glow
            Positioned.fill(
              top: -MediaQuery.of(context).size.height * 0.2,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.topCenter,
                    radius: 0.8,
                    colors: [
                      Color.fromRGBO(19, 127, 236, 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: const LinearGradient(
                                colors: [primaryColor, primaryDarkColor],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: primaryColor.withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                )
                              ],
                            ),
                            child: const Icon(Icons.account_balance_wallet, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 8),
                           Text(
                            'GenZ Bank',
                            style: GoogleFonts.manrope(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white
                            ),
                          ),
                        ],
                      ),
                      
                      Material(
                        color: surfaceDarkColor.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(24),
                           side: BorderSide(color: Colors.grey[800]!, width: 1)
                        ),
                        child: InkWell(
                           onTap: (){},
                           borderRadius: BorderRadius.circular(24),
                           child: Padding(
                             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                             child: Row(
                               children: [
                                 const Icon(Icons.language, color: primaryColor, size: 18),
                                 const SizedBox(width: 6),
                                 Text(
                                  'EN | KH',
                                  style: GoogleFonts.manrope(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[300]
                                  ),
                                ),
                               ],
                             ),
                           ),
                        ),
                      )

                    ],
                  ),
                ),

                // Main Content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(flex: 2),
                         // Hero Visual Area
                        SizedBox(
                           width: 340,
                           height: 340,
                           child: Stack(
                             alignment: Alignment.center,
                             children: [
                               Container(
                                 decoration: BoxDecoration(
                                   shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                      colors: [
                                        primaryColor.withOpacity(0.2),
                                        const Color(0xff9f7aea).withOpacity(0.2),
                                        Colors.transparent,
                                      ],
                                      stops: const [0.0, 1.0, 1.0]
                                    )
                                 ),
                                 child: BackdropFilter(
                                   filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                                   child: Container(color: Colors.transparent,)
                                 ),
                               ),
                               Image.network(
                                 'https://lh3.googleusercontent.com/aida-public/AB6AXuA94X4R07VDnl3cxuFsdEZUZDBCa-4p6RkGMS69nC0ep38_K_9XBMuMXCxg88J3TzFOgGq8xgJa7fjqAwqb3A09-3tXUqC6zqNopefR8URyGiEfBrrp9ISF05tei8_rhzmshXv2g-ao5H1YSFOWl5HerimfD5mIhh6pVpsw3lV75mMUiEvadRtT3W9x5Yb5KqjJl734LOT_DzaLNRR2yUgwVS4OTOEF88ZVdDRgIILoY3KEnl2gcoxQjPi7JgdPoU6kuphk6-NkdKk',
                                 errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.red, size: 150),
                               )
                             ],
                           ),
                        ),

                        const Spacer(flex: 1),

                        // Text Content
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                              colors: [Colors.white, Color(0xffd1d5db)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight
                          ).createShader(bounds),
                          child: Text(
                            'Next Gen\nBanking',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.manrope(
                              fontSize: 52,
                              fontWeight: FontWeight.w800,
                              height: 1.1,
                              color: Colors.white, // This color is necessary for ShaderMask to work
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Manage your finances with the speed of life. Zero fees, 100% secure.',
                           textAlign: TextAlign.center,
                          style: GoogleFonts.manrope(
                            fontSize: 18,
                            color: Colors.grey[400],
                            height: 1.5,
                          ),
                        ),
                        const Spacer(flex: 3),
                      ],
                    ),
                  ),
                ),

                // Action Buttons
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Column(
                    children: [
                       ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                           elevation: 8,
                           shadowColor: primaryColor.withOpacity(0.4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                             Text(
                              'Get Started',
                              style: GoogleFonts.manrope(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward, size: 20, color: Colors.white),
                          ],
                        )
                       ),
                       const SizedBox(height: 12),
                       OutlinedButton(
                         onPressed: (){},
                         style: OutlinedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 56),
                            side: BorderSide(color: Colors.grey[800]!, width: 1),
                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                             foregroundColor: surfaceDarkColor
                         ),
                         child: Text(
                           'Log In',
                            style: GoogleFonts.manrope(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[200]
                            ),
                         ),
                       ),
                        const SizedBox(height: 24),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'Continue as Guest',
                            style: GoogleFonts.manrope(
                              color: Colors.grey[500],
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.grey[500]
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
