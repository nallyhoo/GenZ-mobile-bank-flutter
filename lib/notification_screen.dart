
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const backgroundColorDark = Color(0xFF101922);
    const surfaceDarkColor = Color(0xFF1c2630);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              backgroundColor: backgroundColorDark.withOpacity(0.95),
              pinned: true,
              floating: true,
              snap: true,
              title: Text(
                'Notifications',
                style: GoogleFonts.manrope(
                  fontWeight: FontWeight.w800,
                  fontSize: 28,
                  color: Colors.white,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Mark all as read',
                    style: GoogleFonts.manrope(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(60.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: surfaceDarkColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        _buildTabItem(0, 'All'),
                        _buildTabItem(1, 'Transactions'),
                        _buildTabItem(2, 'Promos'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 24),
            _buildNotificationGroup('Today', [
              _buildTransactionItem(
                icon: Icons.coffee,
                color: Colors.orange,
                title: 'Starbucks Coffee',
                subtitle: 'Payment • 2 mins ago',
                amount: '-\$4.50',
                isUnread: true,
              ),
              _buildTransactionItem(
                icon: Icons.arrow_downward,
                color: Colors.green,
                title: 'Received from Mom',
                subtitle: 'Transfer • 2 hours ago',
                amount: '+\$50.00',
                amountColor: Colors.green.shade400,
                isUnread: true,
              ),
              _buildPromoItem(),
            ]),
            const SizedBox(height: 32),
            _buildNotificationGroup('Yesterday', [
              _buildTransactionItem(
                icon: Icons.lock,
                color: Colors.grey,
                title: 'Password Changed',
                subtitle: 'Security • Yesterday',
              ),
              _buildTransactionItem(
                icon: Icons.shopping_bag,
                color: Colors.blue,
                title: 'Nike Store',
                subtitle: 'Shopping • Yesterday',
                amount: '-\$120.00',
              ),
              _buildTransactionItem(
                icon: Icons.subscriptions,
                color: Colors.purple,
                title: 'Netflix Subscription',
                subtitle: 'Subscription • Yesterday',
                amount: '-\$9.99',
              ),
            ]),
            const SizedBox(height: 100),
          ],
        ),
      ),
       bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildTabItem(int index, String text) {
    final isSelected = _selectedTabIndex == index;
    const primaryColor = Color(0xFF137fec);

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTabIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.white : Colors.grey[400],
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationGroup(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: GoogleFonts.manrope(
            color: Colors.grey[500],
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),
        ...items,
      ],
    );
  }
  Widget _buildTransactionItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    String? amount,
    Color? amountColor,
    bool isUnread = false,
  }) {
    const surfaceDarkColor = Color(0xFF1c2630);
    const primaryColor = Color(0xFF137fec);

    return Opacity(
      opacity: isUnread ? 1.0 : 0.7,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaceDarkColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[800]!.withOpacity(0.5)),
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                if (isUnread)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: surfaceDarkColor, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.manrope(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (amount != null)
              Text(
                amount,
                style: GoogleFonts.manrope(
                  color: amountColor ?? Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoItem() {
    const surfaceDarkColor = Color(0xFF1c2630);
    const primaryColor = Color(0xFF137fec);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.indigo.shade900.withOpacity(0.3),
            surfaceDarkColor,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.indigo.shade900.withOpacity(0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.2),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(Icons.local_activity, color: Colors.indigo, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '50% off Movie Tickets!',
                      style: GoogleFonts.manrope(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.indigo.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'PROMO',
                        style: GoogleFonts.manrope(
                          color: Colors.indigo.shade200,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Get your discount code now for any Legend Cinema location this weekend.',
                  style: GoogleFonts.manrope(
                    color: Colors.grey[300],
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '5 hours ago',
                  style: GoogleFonts.manrope(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const backgroundColorDark = Color(0xFF101922);

    return Container(
      height: 80,
      color: Colors.transparent, // Make container transparent to show app background
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 65,
            decoration: BoxDecoration(
              color: backgroundColorDark.withOpacity(0.95),
              border: Border(
                top: BorderSide(color: Colors.grey[800]!, width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_outlined, 'Home', false, context),
                _buildNavItem(Icons.credit_card, 'Cards', false, context),
                const SizedBox(width: 56), // Placeholder for the floating button
                _buildNavItem(Icons.notifications, 'Alerts', true, context),
                _buildNavItem(Icons.person_outline, 'Profile', false, context),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: GestureDetector(
              onTap: () {
                // Handle scan button tap
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryColor,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected, BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? primaryColor : Colors.grey[500],
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: isSelected ? primaryColor : Colors.grey[500],
          ),
        )
      ],
    );
  }
}
