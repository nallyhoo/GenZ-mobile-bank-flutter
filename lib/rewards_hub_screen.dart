import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RewardsHubScreen extends StatelessWidget {
  const RewardsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFee2bbd);
    const backgroundColor = Color(0xFF22101d);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor.withOpacity(0.8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Rewards Hub',
            style: GoogleFonts.splineSans(
                fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const _HeroSection(),
              const SizedBox(height: 24),
              const _ProgressModule(),
              const SizedBox(height: 24),
              const _QuickActions(),
              const SizedBox(height: 24),
              const _EarnHistory(),
              const SizedBox(height: 24),
              const _HotDrops(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFee2bbd);
    return Column(
      children: [
        Container(
          width: 128,
          height: 128,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD700), Color(0xFF996515)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.5),
                blurRadius: 40,
                spreadRadius: -10,
              ),
            ],
            border: Border.all(color: const Color(0xFFFDB931).withOpacity(0.3), width: 4)
          ),
          child: const Center(
            child: Icon(
              Icons.military_tech,
              color: Colors.white,
              size: 64,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('2,450', style: GoogleFonts.splineSans(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
        Text('Gold Member', style: GoogleFonts.splineSans(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor, letterSpacing: 1)),
        const SizedBox(height: 8),
        Text(
          'Level up to unlock exclusive merch & cashbacks!',
          textAlign: TextAlign.center,
          style: GoogleFonts.splineSans(color: Colors.grey[400], fontSize: 14),
        ),
      ],
    );
  }
}

class _ProgressModule extends StatelessWidget {
  const _ProgressModule();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Next Tier: Platinum 💎', style: GoogleFonts.splineSans(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text('150 pts to go', style: GoogleFonts.splineSans(color: Colors.grey[400], fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 16,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: 0.85,
                    backgroundColor: const Color(0xFF362030),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFee2bbd)),
                  ),
                ),
              ),
               const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Gold', style: GoogleFonts.splineSans(color: Colors.grey[500], fontSize: 10)),
                  Text('Platinum', style: GoogleFonts.splineSans(color: Colors.grey[500], fontSize: 10)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionItem(Icons.redeem, 'Redeem', const Color(0xFFee2bbd)),
        _buildActionItem(Icons.swap_horiz, 'Transfer', Colors.blue),
        _buildActionItem(Icons.confirmation_number, 'Vouchers', Colors.green),
      ],
    );
  }

  Widget _buildActionItem(IconData icon, String label, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.splineSans(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }
}

class _EarnHistory extends StatelessWidget {
  const _EarnHistory();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Earn History', style: GoogleFonts.splineSans(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('View All', style: GoogleFonts.splineSans(color: const Color(0xFFee2bbd), fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 150,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildHistoryCard('Starbucks', 'Yesterday', '+50 pts', Colors.green.shade700, 'SB'),
              const SizedBox(width: 16),
              _buildHistoryCard('Grab Ride', 'Today', '+20 pts', Colors.green.shade500, 'GR'),
               const SizedBox(width: 16),
              _buildHistoryCard('Cineplex', '2 days ago', '+100 pts', Colors.red.shade600, 'MC'),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildHistoryCard(String title, String subtitle, String points, Color logoColor, String logoText) {
    return ClipRRect(
       borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
         filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 140,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
             color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(backgroundColor: logoColor, child: Text(logoText, style: GoogleFonts.splineSans(color: Colors.white, fontWeight: FontWeight.bold))),
              const SizedBox(height: 8),
              Text(title, style: GoogleFonts.splineSans(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: GoogleFonts.splineSans(color: Colors.grey[400], fontSize: 12)),
              const Spacer(),
               const Divider(color: Colors.white12),
              Text(points, style: GoogleFonts.splineSans(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}

class _HotDrops extends StatelessWidget {
  const _HotDrops();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Hot Drops 🔥', style: GoogleFonts.splineSans(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildRewardCard('Free Bubble Tea', 'Koi Thé Cambodia', '500 pts', 'https://lh3.googleusercontent.com/aida-public/AB6AXuDLpIowteal4f-P1R4IB3-ryosjNQyis_osE3lR_G6iI898L4-QkmCxp5kfa24HUunpfzNVmNvxWpI3k_3VSG36lOmM_lUAfEYhfMdmGTfhq3m9rAavdY07KdU1zy315gzc-yueqo-HXwE-zUPhmpxkFzgNhQJCx29o1cKlob0kCZjWIZMPQXv16AmOfU1o3pXgkE6VupujDm-fdj9RH_9Le89YIbRcI98fZYw3Rf3hVppC_6ws2Udw3PW2hvMg72VC1uDH4O9_W7A'),
            _buildRewardCard('\$5 Steam Card', 'Digital Code', '1200 pts', 'https://lh3.googleusercontent.com/aida-public/AB6AXuAj_hYQTQHsJ1HxsY_vH_pcxCjGIYvAFWZ9X0c8U7iMIctv1_d9zdzQCD6d2CZNamdTwqkoQiV_xbt5osoPEGD-JIMA2Z6YrwowlHI_2QncoLvO_DWFA_q5Kh8GHsVFN1eUFb_w0Adb2RAvUhynu7lHAwVEwLeIJm9aiO9paZ3kAHvdq1WQxlxE-xe4UwkGlIETZJR3P5uLSXNttjLKTyZtU4HkP69VgIQbWqc1pnxeeGMqei4uwkxwkeLA23KP3lCgWBobwm46jb4'),
            _buildRewardCard('Movie Ticket -50%', 'Legend Cinema', '800 pts', 'https://lh3.googleusercontent.com/aida-public/AB6AXuDBmq1XCnmyn36S_veX1juOiLSMfu7l92KUOjb6mRinA8w4HmYmq23Ye4BRrE2rHT56_qpFsUQOqZjgpC7_GYdeoIVvX-LsgkmfX2IXWefNyyqsu1Yta96fNdblMHv-YBzHl7Vjr_K13gFIm4m2SzPeJgFsTRdcUJToxf4lgpYGeiuegtM9F-VmzgfKMzf-QEjAWnvRcRAY_UY4_uFj3uO3MCDE6R9l61NdfEMV0pM28FO7sBDdkG1gUVwZ8WrkqewhyMzy2zpseMU'),
             Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[800]!, width: 2, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(16)
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.grid_view, color: Colors.grey, size: 48),
                     SizedBox(height: 8),
                     Text('View All Rewards', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ],
                )
             )
          ],
        ),
      ],
    );
  }

  Widget _buildRewardCard(String title, String subtitle, String points, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF362030),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
               child: Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Text(points, style: GoogleFonts.splineSans(color: const Color(0xFFee2bbd), fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.splineSans(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(subtitle, style: GoogleFonts.splineSans(color: Colors.grey[400], fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFee2bbd);
    
    return BottomAppBar(
      color: const Color(0xFF362030),
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', false, context),
          _buildNavItem(Icons.redeem, 'Rewards', true, context, isCentral: true),
          _buildNavItem(Icons.qr_code_scanner, 'Scan', false, context),
          _buildNavItem(Icons.person, 'Profile', false, context),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, BuildContext context, {bool isCentral = false}) {
    final color = isActive ? const Color(0xFFee2bbd) : Colors.grey[400];
    if (isCentral) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Text(label, style: GoogleFonts.splineSans(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      );
    }
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.splineSans(color: color, fontSize: 10, fontWeight: FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}
