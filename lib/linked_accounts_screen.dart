import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LinkedAccountsScreen extends StatelessWidget {
  const LinkedAccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Stack(
        children: [
          Column(
            children: [
              const _Header(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: const [
                    _ContextBanner(),
                    _ListHeader(),
                    _AccountCard(
                      bankName: 'ABA Bank',
                      accountType: 'Mobile Savings',
                      accountNumber: '•••• 8821',
                      logo: _BankLogo(shortName: 'ABA', bgColor: Color(0xFF005F86)),
                      isActive: true,
                    ),
                    _AccountCard(
                      bankName: 'ACLEDA Bank',
                      accountType: 'ToanChet Account',
                      accountNumber: '•••• 9901',
                      logo: _BankLogo(shortName: 'ACLEDA', bgColor: Color(0xFFBD9C5E)),
                      isActive: true,
                    ),
                    _AccountCard(
                      bankName: 'Prince Bank',
                      accountType: 'Checking • Needs Re-auth',
                      accountNumber: '•••• 4420',
                      logo: _BankLogo(shortName: 'Prince', bgColor: Colors.purple, isGrayscale: true),
                      isActive: false,
                    ),
                    _SecurityBadge(),
                    SizedBox(height: 120), // Space for FAB and Nav
                  ],
                ),
              ),
            ],
          ),
          const _FloatingActionButton(),
          const _BottomNavBar(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(context, Icons.arrow_back, () => Navigator.of(context).pop()),
          Text('Linked Accounts', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          _buildIconButton(context, Icons.help, () {}),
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

class _ContextBanner extends StatelessWidget {
  const _ContextBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [Color(0xFF1c252e), Color(0xFF101922)]),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt, color: Color(0xFF137fec), size: 16),
              const SizedBox(width: 8),
              Text('Fast Transfers', style: GoogleFonts.inter(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Connect your other accounts for instant transfers via Bakong. 🇰🇭 Safe & Secure.',
            style: GoogleFonts.inter(color: Colors.grey[300], height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _ListHeader extends StatelessWidget {
  const _ListHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 4, right: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('YOUR BANKS', style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
          Text('Manage', style: GoogleFonts.inter(color: const Color(0xFF137fec), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  final String bankName, accountType, accountNumber;
  final Widget logo;
  final bool isActive;

  const _AccountCard({
    required this.bankName,
    required this.accountType,
    required this.accountNumber,
    required this.logo,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isActive ? 1.0 : 0.7,
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1c252e),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                logo,
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(bankName, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(accountType, style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14)),
                    ],
                  ),
                ),
                Icon(isActive ? Icons.more_vert : Icons.error, color: isActive ? Colors.grey[400] : Colors.red[400]),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: Colors.white12, height: 1),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(accountNumber, style: GoogleFonts.inter(color: Colors.grey[400], fontFamily: 'monospace')), 
                const SizedBox(width: 8),
                Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: isActive ? Colors.green : Colors.red)),
                const Spacer(),
                TextButton(onPressed: (){}, child: Text(isActive ? 'View Balance' : 'Reconnect')),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _BankLogo extends StatelessWidget {
  final String shortName;
  final Color bgColor;
  final bool isGrayscale;

  const _BankLogo({required this.shortName, required this.bgColor, this.isGrayscale = false});

  @override
  Widget build(BuildContext context) {
    Widget logo = Container(
      width: 48, 
      height: 48,
      decoration: BoxDecoration(shape: BoxShape.circle, color: bgColor),
      child: Center(child: Text(shortName, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold))),
    );
    return isGrayscale ? ColorFiltered(colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.saturation), child: logo) : logo;
  }
}

class _SecurityBadge extends StatelessWidget {
  const _SecurityBadge();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.verified_user, color: Colors.grey[600], size: 16),
          const SizedBox(width: 8),
          Text('Bank-grade Security • KHQR Verified', style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }
}

class _FloatingActionButton extends StatelessWidget {
  const _FloatingActionButton();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100,
      right: 16,
      child: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFF137fec),
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text('Link New Bank', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1c2127).withOpacity(0.95),
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 'Home', false, context),
            _buildNavItem(Icons.swap_horiz, 'Transfers', false, context),
            _buildNavItem(Icons.qr_code_scanner, 'Scan', false, context, isCentral: true),
            _buildNavItem(Icons.account_balance_wallet, 'Cards', false, context),
            _buildNavItem(Icons.person, 'Profile', true, context),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, BuildContext context, {bool isCentral = false}) {
    final color = isActive ? const Color(0xFF137fec) : Colors.grey[400];
    if (isCentral) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF283039),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF1c2127), width: 4),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.inter(color: color, fontSize: 10, fontWeight: FontWeight.w500)),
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
            Text(label, style: GoogleFonts.inter(color: color, fontSize: 10, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
