import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectTransferMethodScreen extends StatelessWidget {
  const SelectTransferMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColorDark = Color(0xFF101922);
    const surfaceDarkColor = Color(0xFF1c2630);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      appBar: AppBar(
        backgroundColor: backgroundColorDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Send Money',
          style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          _SearchBar(),
          SizedBox(height: 24),
          _RecentContacts(),
          SizedBox(height: 24),
          _AllMethods(),
        ],
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    const surfaceDarkColor = Color(0xFF1c2630);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      height: 48,
      decoration: BoxDecoration(
        color: surfaceDarkColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.grey[500]),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              style: GoogleFonts.manrope(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search banks or wallets...',
                hintStyle: GoogleFonts.manrope(color: Colors.grey[500]),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentContacts extends StatelessWidget {
  const _RecentContacts();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent',
          style: GoogleFonts.manrope(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _AddContactButton(),
              _ContactAvatar(
                imageUrl:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuC6i3Wvcy3LIGDJieCkJR2Nq6WgSSPPomHJp8nDzK3wq57sqy8B1PTW7c7G71nQRjoqK6tSuUJY1brGd3Gfa8Zz05jV12yvQYYpQAdxii-GT1HkkuZ-WTKCmOqo-l1ZZDm6I3DhWv1FFKS5flejOJu-M85rqRsC5lYfvCm-O2gGrbiPoJNVlvb7MXzZUjDOiTacjTGsbYQdxkKr9igMv-CjMatolZcFT9JVGtVTlLS55vEdn7M-sAjmPl6OD3u1zB56iGdE2EmwZVY',
                name: 'Sophea',
              ),
              _ContactAvatar(
                imageUrl:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuBgmPKs_ljsUp3G4pIdM6RQU8cxYJe6TSfnSFdcbXlwRmV9jJdXpIwW-R2RWh41ScnZnRFjiRNvJwJ9EeEpkmSwvCxHFlzz51UPxGKfS4pAy5EX8Yce-LTudMARll2XU6wt5FZbWnQv4sQ-ArnlLKe3quqfClapSu4pVwNgR_FeheiBcmOS9n0AzQvZrk8bf-o4xRxJgeNJlQoNgV1iqPBpNM48ZIPOEj63ObBtNzOUTB2W61LqfwnVUvvpO--r8yFhqbC40twcSeE',
                name: 'Dara',
              ),
              _ContactAvatar(
                imageUrl:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuDDZ-huhBKHJh2xWI5fhSaoW3l2R3IKXiiGsQIQ3Yt1hCzqxFn-ipNskZQvAsK8RRwWj-0Roq2Cimr04M9TynSQMUmkuJuVehTx1wbm0zv9a7m7xDC0PkGtzC0uOXYwEuCSkeUJzjTpbN8XziIDJXK01XONs6L2ZmsAHmBIMKmQRVxW-CmluRzWO8pq-ZE3NxfY_p_31YkC4nnHEInojME1A5Ag4T_o5DootRRup0eVMI5UT7v3kw6LJNMVBdAj6RAUgWkjNRilfbQ',
                name: 'Chanthou',
              ),
              _ContactAvatar(
                imageUrl:
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuD1HHg0u_-heWGsU5V-M2P9yMt5NuJ06I57zvYvdECGKEjwjUoEz1oL8Iqskyz_GW4nu1k9K6mmwBqtYvTBJFiRCx5qIMtqVd-neckXBiiQD5iYjbiB87yLyCKS4A4mIZ3jQLhd_dI1q8yNKcBI1WLRkbTxKpJlEyMBo9lJZBDj6N3ZlsHGT8-QlOuYkRQ26ooB5Wknhupfotd0fhSYPiln12c-R0UkLhRz8ydhzZBC3A43_LWhYgdLx1pYaDWOcAu9Du-LxogNqps',
                name: 'Visal',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AddContactButton extends StatelessWidget {
  const _AddContactButton();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withOpacity(0.1),
              border: Border.all(color: primaryColor.withOpacity(0.5), width: 2, style: BorderStyle.solid),
            ),
            child: const Icon(Icons.add, color: primaryColor, size: 24),
          ),
          const SizedBox(height: 8),
          Text('New', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}

class _ContactAvatar extends StatelessWidget {
  final String imageUrl;
  final String name;

  const _ContactAvatar({required this.imageUrl, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(height: 8),
          Text(name, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}

class _AllMethods extends StatelessWidget {
  const _AllMethods();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'All Methods',
          style: GoogleFonts.manrope(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.1, // Adjust for desired height
          children: const [
            _MethodCard(
              icon: Icons.perm_contact_calendar,
              title: 'To Phone',
              subtitle: 'Instant transfer',
              iconColor: Color(0xFF137fec),
              iconBgColor: Color(0xFF137fec), 
            ),
             _MethodCard(
              icon: Icons.qr_code_scanner,
              title: 'Scan KHQR',
              subtitle: 'Pay merchants',
              iconColor: Colors.white,
              iconBgColor: Color(0xFF137fec),
              isSpecial: true,
            ),
            _MethodCard(
              icon: Icons.account_balance,
              title: 'Bank Account',
              subtitle: 'Local transfers',
              iconColor: Colors.purple,
              iconBgColor: Colors.purple,
            ),
             _MethodCard(
              isImage: true,
              image: 'ABA',
              title: 'ABA Bank',
              subtitle: 'Partner',
              iconColor: Colors.transparent,
              iconBgColor: Color(0xFF005788),
            ),
             _MethodCard(
              isImage: true,
              image: 'ACLEDA\nBANK',
              title: 'ACLEDA',
              subtitle: 'Partner',
              iconColor: Colors.transparent,
              iconBgColor: Colors.white,
              isAcelda: true,
            ),
             _MethodCard(
              isImage: true,
              isWing: true,
              image: 'Wing',
              title: 'Wing Bank',
              subtitle: 'Partner',
              iconColor: Colors.white,
              iconBgColor: Color(0xFF9ACD32),
            ),
          ],
        ),
      ],
    );
  }
}

class _MethodCard extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color iconBgColor;
  final String? image;
  final bool isImage;
  final bool isSpecial;
  final bool isAcelda;
  final bool isWing;

  const _MethodCard({
    this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.iconBgColor,
    this.image,
    this.isImage = false,
    this.isSpecial = false,
    this.isAcelda = false,
    this.isWing = false,
  });

  @override
  Widget build(BuildContext context) {
    const surfaceDarkColor = Color(0xFF1c2630);
    const primaryColor = Color(0xFF137fec);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceDarkColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSpecial ? primaryColor.withOpacity(0.4) : Colors.grey[800]!,
        ),
        boxShadow: isSpecial
            ? [BoxShadow(color: primaryColor.withOpacity(0.15), blurRadius: 15, spreadRadius: -3)]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isImage ? iconBgColor : iconBgColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: isImage
                ? Center(
                    child: Text(
                      image!,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        color: isAcelda ? const Color(0xFF0E3E7D) : Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: isAcelda ? 8 : 10,
                        fontStyle: isWing ? FontStyle.italic : FontStyle.normal
                      ),
                    ),
                  )
                : Icon(icon, color: iconColor, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const surfaceDarkColor = Color(0xFF1c2127);

    return BottomAppBar(
      color: surfaceDarkColor.withOpacity(0.95),
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 'Home', false),
            _buildNavItem(Icons.swap_horiz, 'Transfers', true),
            const SizedBox(width: 40), // For the floating button
            _buildNavItem(Icons.payments, 'Bills', false),
            _buildNavItem(Icons.person, 'Profile', false),
          ],
        ),
      ),
      // Add floating action button here if needed
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    const primaryColor = Color(0xFF137fec);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? primaryColor : Colors.grey[500],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 10,
            color: isSelected ? primaryColor : Colors.grey[500],
          ),
        )
      ],
    );
  }
}
