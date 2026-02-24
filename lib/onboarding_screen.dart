
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'welcome_screen.dart';

// A model for the onboarding content
class OnboardingItem {
  final String imageUrl;
  final String title;
  final String description;

  OnboardingItem({
    required this.imageUrl,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Dummy data for the carousel
  final List<OnboardingItem> _onboardingData = [
    OnboardingItem(
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDNES_yCWtMj-qs-WPVPuokCR_4UaNoHR-vxbZs-Nu2_TP8PF2qZiLA8KWfz09WD9TRM522STQNh1CD9mIkcm_AQ_39zBh1872I0eMkNWJkGKcgZO7wE9ALxii-215kMWAh6ZWvyNLpja4azD7YWOgXbRXm2m3vUMSP4iKa78eecT_ouZXkkE3Nsa6LxO5X8ic35Q-xk3bcCnvjl7xQrRWx7u3knrFYc7y2sx8RZes2rbB0vX_dx7Fkof8e92FAdoMuqX0_Llu6C4M',
      title: 'Send money in seconds',
      description:
          'Instant transfers to any bank in Cambodia. No fees, just speed.',
    ),
    OnboardingItem(
      imageUrl:
          'https://storage.googleapis.com/aida-images/community-managed/3d-icons/security-icon-3d-illustration-png.png',
      title: 'Bank with confidence',
      description:
          'Your security is our priority. State-of-the-art encryption and fraud detection.',
    ),
    OnboardingItem(
      imageUrl:
          'https://storage.googleapis.com/aida-images/community-managed/3d-icons/card-icon-3d-illustration-png.png',
      title: 'Your virtual card',
      description:
          'Manage your spending with a free, customizable virtual card.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const backgroundColorDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      body: Stack(
        children: [
          // Main content
          Column(
            children: [
              // Illustration Area
              Expanded(
                flex: 3,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    final item = _onboardingData[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          constraints: BoxConstraints(
                            maxHeight: MediaQuery.of(context).size.height * 0.4,
                          ),
                          child: Image.network(
                            item.imageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                                  Icons.error,
                                  color: Colors.red,
                                  size: 100,
                                ),
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Content Panel
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ).copyWith(bottom: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Text Content
                      Text(
                        _onboardingData[_currentPage].title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _onboardingData[_currentPage].description,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.blueGrey[300],
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Carousel Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_onboardingData.length, (
                          index,
                        ) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: _currentPage == index ? 24 : 8,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? primaryColor
                                  : Colors.grey.shade800,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 32),

                      // Action Button
                      ElevatedButton(
                        onPressed: () {
                          if (_currentPage < _onboardingData.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            _completeOnboarding();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          minimumSize: const Size(double.infinity, 60),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 8,
                          shadowColor: primaryColor.withOpacity(0.4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Next',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward,
                              size: 20,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Skip Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 16,
            child: TextButton(
              onPressed: _completeOnboarding,
              child: Text(
                'Skip',
                style: GoogleFonts.manrope(
                  color: Colors.blueGrey[300],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
