import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountOverviewScreen extends StatelessWidget {
  const AccountOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColorDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 80), // Space for bottom nav
                children: const [
                  _NetWorthSection(),
                  _QuickActions(),
                  _AccountsList(),
                  _RecentActivity(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuCxKcH1iCgMMG81THmmq9ijLQddfuAwjljXGmhgohb6uBdbhvyueigxbqiSMOX-SXSROMK__CBFCcMj3ahIZ8kSfIp2mdYVIWKmDDtfKdRUbT4FtBzvZCUYU7cqi_1-oeT1gg6sfxXHjOV0445Ra0lp7XfRyb_N6jqavc4F0R33b3UPeA7gM2eUrOkTdcDFfwoAyhAO2_Hi7eT60bigtMkwAlcr24jgspEbpVSsQF3m0-vi21ySkMpfeggS612-JdjgqwCTtaN3xvo'),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning,',
                    style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12),
                  ),
                  Text(
                    'Sopheak',
                    style: GoogleFonts.manrope(
                        color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Stack(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications, color: Colors.white70),
                  ),
                   Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF101922), width: 1.5),
                      ),
                    ),
                  )
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.settings, color: Colors.white70),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _NetWorthSection extends StatelessWidget {
  const _NetWorthSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Total Net Worth',
                style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14),
              ),
              const SizedBox(width: 8),
              Icon(Icons.visibility, color: Colors.grey[500], size: 18),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '\$4,520.00',
            style: GoogleFonts.manrope(
                color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1c242d).withAlpha(204),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[800]!)
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.trending_up, color: Colors.green, size: 16),
                const SizedBox(width: 4),
                Text(
                  '+2.4%',
                  style: GoogleFonts.manrope(
                      color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(width: 4),
                 Text(
                  'today',
                  style: GoogleFonts.manrope(
                      color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionItem(Icons.send, 'Send', isPrimary: true),
          _buildActionItem(Icons.qr_code_scanner, 'Scan'),
          _buildActionItem(Icons.add_card, 'Top-up'),
          _buildActionItem(Icons.history, 'History'),
        ],
      ),
    );
  }

  Widget _buildActionItem(IconData icon, String label, {bool isPrimary = false}) {
     const surfaceDarkColor = Color(0xFF1c242d);
    const primaryColor = Color(0xFF137fec);

    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: isPrimary ? primaryColor : surfaceDarkColor,
            shape: BoxShape.circle,
            border: !isPrimary ? Border.all(color: Colors.grey[800]!) : null,
            boxShadow: isPrimary ? [BoxShadow(color: primaryColor.withAlpha(77), blurRadius: 10, spreadRadius: 2)] : [],
          ),
          child: Icon(icon, color: isPrimary ? Colors.white : primaryColor, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.manrope(color: Colors.grey[300], fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _AccountsList extends StatelessWidget {
  const _AccountsList();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your Accounts',
                style: GoogleFonts.manrope(
                    color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'See All',
                style: GoogleFonts.manrope(
                    color: const Color(0xFF137fec), fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _AccountCard(
            icon: Icons.account_balance_wallet,
            title: 'Main Savings',
            accountNumber: '123 456 789',
            balance: '\$3,200.00',
            color: Color(0xFF137fec),
          ),
          const SizedBox(height: 16),
          const _AccountCard(
            icon: Icons.credit_card,
            title: 'Virtual Visa',
            accountNumber: '•••• 4421',
            balance: '\$450.00',
            color: Colors.purple,
          ),
            const SizedBox(height: 16),
            const _GoalCard(),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String accountNumber;
  final String balance;
  final Color color;

  const _AccountCard({
    required this.icon,
    required this.title,
    required this.accountNumber,
    required this.balance,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
     const surfaceDarkColor = Color(0xFF1c242d);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceDarkColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                     width: 44,
                     height: 44,
                     decoration: BoxDecoration(
                       color: Colors.grey[800],
                       borderRadius: BorderRadius.circular(12)
                     ),
                     child: Icon(icon, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.manrope(
                            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                       const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            accountNumber,
                            style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12, fontFeatures: const [FontFeature.tabularFigures()]),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.copy, color: Colors.grey[500], size: 14)
                        ],
                      )
                    ],
                  ),
                ],
              ),
              Text(
                balance,
                style: GoogleFonts.manrope(
                    color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
           SizedBox(
             height: 40,
             child: Sparkline(color: color,filled: true), // Simplified sparkline
           )
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard();

  @override
  Widget build(BuildContext context) {
    const surfaceDarkColor = Color(0xFF1c242d);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceDarkColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                   Container(
                     width: 44,
                     height: 44,
                     decoration: BoxDecoration(
                       color: Colors.grey[800],
                       borderRadius: BorderRadius.circular(12)
                     ),
                     child: const Icon(Icons.flight_takeoff, color: Colors.orange, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Trip to Siem Reap',
                        style: GoogleFonts.manrope(
                            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Goal: \$1,200.00',
                        style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '\$870.00',
                style: GoogleFonts.manrope(
                    color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.72,
              backgroundColor: Colors.grey[800],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 6),
           Align(
            alignment: Alignment.centerRight,
             child: Text(
              '72% completed',
              style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 10),
                       ),
           ),
        ],
      ),
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Transactions',
            style: GoogleFonts.manrope(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildActivityItem(
              Icons.shopping_bag, 'Aeon Mall Phnom Penh', 'Today, 10:30 AM', '-\$45.50'),
          const SizedBox(height: 16),
          _buildActivityItem(
              Icons.coffee, 'Brown Coffee', 'Yesterday, 4:15 PM', '-\$3.25'),
        ],
      ),
    );
  }

  Widget _buildActivityItem(IconData icon, String title, String subtitle, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF1c242d),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.grey[800]!)
              ),
              child: Icon(icon, color: Colors.white70, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                      color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        Text(
          amount,
          style: GoogleFonts.manrope(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: const Color(0xFF1c242d).withAlpha(242),
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(context, Icons.home, 'Home', isSelected: true, isFilled: true),
            _buildNavItem(context, Icons.credit_card, 'Cards'),
            const SizedBox(width: 48), // The space for the floating action button
            _buildNavItem(context, Icons.pie_chart, 'Invest'),
            _buildNavItem(context, Icons.person, 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label, {bool isSelected = false, bool isFilled = false}) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF137fec) : Colors.grey[500],
              size: 24,
              // This is a way to simulate the 'FILL' property for icons
              semanticLabel: isFilled ? 'filled' : 'outlined',
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? const Color(0xFF137fec) : Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A simplified sparkline widget
class Sparkline extends StatelessWidget {
  final Color color;
  final bool filled;

  const Sparkline({super.key, required this.color, this.filled = false});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SparklinePainter(color: color, filled: filled),
      child: Container(),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final Color color;
    final bool filled;


  _SparklinePainter({required this.color, required this.filled});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.quadraticBezierTo(size.width * 0.1, size.height * 0.7, size.width * 0.2, size.height * 0.75);
    path.cubicTo(size.width * 0.3, size.height * 0.8, size.width * 0.4, size.height * 0.3, size.width * 0.6, size.height * 0.4);
    path.cubicTo(size.width * 0.8, size.height * 0.5, size.width * 0.9, size.height * 0.1, size.width, size.height*0.2);
    
    canvas.drawPath(path, paint);

    if (filled) {
      final fillPath = Path.from(path);
      fillPath.lineTo(size.width, size.height);
      fillPath.lineTo(0, size.height);
      fillPath.close();

      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withAlpha(51), color.withAlpha(0)],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      canvas.drawPath(fillPath, fillPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
