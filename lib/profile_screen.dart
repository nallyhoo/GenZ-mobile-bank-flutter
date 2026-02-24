import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Column(
        children: [
          const _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(0),
              children: const [
                _ProfileCard(),
                _StatsRow(),
                SizedBox(height: 24),
                _SettingsMenu(),
                _LogoutButton(),
                _AppVersion(),
              ],
            ),
          ),
        ],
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
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(context, Icons.arrow_back, () => Navigator.of(context).pop()),
          Text('My Profile', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          _buildIconButton(context, Icons.settings, () {}),
        ],
      ),
    );
  }

  Widget _buildIconButton(BuildContext context, IconData icon, VoidCallback onPressed) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF1c252e),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 56,
            backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCAZw4JIpLt1HUOO07o1UfMrFl9O__dY95byM6WD8RtRXXHjzmkUWgJ6gTXg8Cbqbvn88Z9A5StFgWxo1X5OLCE38kLqfIF6pou66L8ZqjdewjgzLdzXL_IjFqmqgyI5hjhY0fNFijJGct8A3TUZAQ3OAvFNTiVrQVlDzOY0VbyDICcpGGV2rhfXyFCY8RIXLRlWqebS1fQ78ouTDAhIt7LXWXzTzlKLpNNrAOuhw9UKT_RWwLzOy9rZB3pM_8GA342WaVWDhQqwy4'),
          ),
          const SizedBox(height: 16),
          Text('Sokha Chan', style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text('+855 12 345 678', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 14)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1c252e),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: Colors.grey[800]!),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.diamond, color: Color(0xFF137fec), size: 16),
                const SizedBox(width: 8),
                Text('PLATINUM MEMBER', style: GoogleFonts.plusJakartaSans(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: _StatBox(
              label: 'Account ID',
              value: '8829 1029',
              icon: Icons.content_copy,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatBox(
              label: 'Rewards Points',
              value: '12,450',
              icon: Icons.star,
              iconColor: Colors.amber,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? iconColor;

  const _StatBox({required this.label, required this.value, required this.icon, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1c252e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(value, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              const Spacer(),
              Icon(icon, color: iconColor ?? const Color(0xFF137fec), size: 16),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsMenu extends StatelessWidget {
  const _SettingsMenu();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Account'),
          _buildMenuCard([
            _MenuItem(icon: Icons.person, title: 'Personal Info', subtitle: 'Name, Email, Address'),
            _MenuItem(icon: Icons.shield_lock, title: 'Security & FaceID', subtitle: 'Password, Biometrics'),
          ]),
          const SizedBox(height: 24),
          _buildSectionHeader('Preferences'),
          _buildMenuCard([
            _MenuItem(icon: Icons.language, title: 'Language', subtitle: 'English (US)', trailing: const Text('EN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            _MenuItem(icon: Icons.headset_mic, title: 'Help & Support', subtitle: 'FAQ, Contact Us'),
          ]),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
      child: Text(title.toUpperCase(), style: GoogleFonts.plusJakartaSans(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }

  Widget _buildMenuCard(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1c252e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) => items[index],
        separatorBuilder: (context, index) => Divider(color: Colors.grey[800], height: 1, indent: 64),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;

  const _MenuItem({required this.icon, required this.title, required this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFF137fec).withOpacity(0.2),
                child: Icon(icon, color: const Color(0xFF137fec)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text(subtitle, style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton.icon(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 56),
          backgroundColor: Colors.red.withOpacity(0.1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        icon: const Icon(Icons.logout, color: Colors.red),
        label: Text('Log Out', style: GoogleFonts.plusJakartaSans(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}

class _AppVersion extends StatelessWidget {
  const _AppVersion();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 24.0),
      child: Text(
        'Version 2.4.0',
        style: GoogleFonts.plusJakartaSans(color: Colors.grey[600], fontSize: 12),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: const Color(0xFF1c2127),
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', false, context),
          _buildNavItem(Icons.swap_horiz, 'Transfers', false, context),
          const _CentralButton(),
          _buildNavItem(Icons.credit_card, 'Cards', false, context),
          _buildNavItem(Icons.person, 'Profile', true, context),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, BuildContext context) {
    final color = isActive ? const Color(0xFF137fec) : Colors.grey[400];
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
            Text(label, style: GoogleFonts.plusJakartaSans(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _CentralButton extends StatelessWidget {
  const _CentralButton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 24), // Placeholder for the label of the central button
      ],
    );
  }
}
