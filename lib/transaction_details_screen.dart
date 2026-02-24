import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionDetailsScreen extends StatelessWidget {
  const TransactionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF101922),
      body: Column(
        children: [
          _Header(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  _MapSection(),
                  SizedBox(height: 24),
                  _MerchantDetailsCard(),
                  SizedBox(height: 24),
                  _ActionGrid(),
                  SizedBox(height: 24),
                  _HistoryContext(),
                ],
              ),
            ),
          ),
          _Footer(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      decoration: BoxDecoration(
        color: const Color(0xFF101922).withOpacity(0.8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white), onPressed: () {}),
          Text('Transaction Details', style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          IconButton(icon: const Icon(Icons.more_vert, color: Colors.white), onPressed: () {}),
        ],
      ),
    );
  }
}

class _MapSection extends StatelessWidget {
  const _MapSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 192,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCf9zx7Hp_JUl0n3Yk_71pePb_hwCVr5bVvfTiKUK8b2I2mZn2foXgQmIITxvY6I2_Iw38Is6nod_-NqEcZ3Azx0JA6UzWOLkBHvcNyKnv29zMy2pIklbZ6yC5SjLA1RFQOPk9BKix8n15oKurpIzFMLmkb5cTOufFqAGZskI9S1meNnHozxvvF_G2IMvZzd56FyccxS83m4eIDy-chVYY3Ke3mMOJH9UkGElmDDPewdcmb-viW2-WEeZ-g_AgXtqMuEVS8TMWOU28'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Color(0xFF137fec),
                  child: Icon(Icons.storefront, color: Colors.white, size: 28),
                ),
                 SizedBox(height: 4),
                 CircleAvatar(radius: 4, backgroundColor: Colors.black38)
              ],
            ),
          ),
          Positioned(
            bottom: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(children: [ 
                const Icon(Icons.location_on, color: Color(0xFF137fec), size: 16),
                const SizedBox(width: 4),
                Text('TK Avenue, Phnom Penh', style: GoogleFonts.manrope(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))
              ]),
            ),
          )
        ],
      ),
    );
  }
}

class _MerchantDetailsCard extends StatelessWidget {
  const _MerchantDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1c242e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!)
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundImage: const NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuChvI9PHVhVQFVtGhMrpow7jCMJmObjCTBF9vUXyvPfMPWx5FK7ld7CaPhDPwoSZRQPrraPeXMrf3qzoYn7skFx8z-VamA6qlwkrl9r0XnF5_uz3MSgqkWB8Fx-VWj6-gvzN9xhgrNlCQPYazDLjf18XdkY0tEj7RMRmRDc7kq14B32z_R_ZSH7zZjOITmsoLI1xkWvw02G49A78WDC2rovYjzehJJm8-HxC0yFCRRDHmNVHUeII6Yg2oOm70m1xz0LCWGqzEhaUi0'),
          ),
          const SizedBox(height: 16),
          Text('Koi Thé - TK Avenue', style: GoogleFonts.manrope(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _CategoryChip(),
              const SizedBox(width: 8),
              Text('•', style: GoogleFonts.manrope(color: Colors.grey[400])),
              const SizedBox(width: 8),
              Text('Today, 10:42 AM', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
            ],
          ),
          const SizedBox(height: 16),
          Text('-\$4.50', style: GoogleFonts.manrope(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
          Text('≈ ៛18,500', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 16)),
          const Divider(color: Colors.white12, height: 32),
          _buildDetailRow('Status', 'Completed', isStatus: true),
          const SizedBox(height: 8),
          _buildDetailRow('Transaction ID', 'TXN-882910392'),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isStatus = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.manrope(color: Colors.grey[400])),
        isStatus 
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Row(children: [const Icon(Icons.check_circle, color: Colors.green, size: 16), const SizedBox(width: 4), Text(value, style: GoogleFonts.manrope(color: Colors.green, fontWeight: FontWeight.bold))])) 
            : Text(value, style: GoogleFonts.sourceCodePro(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF137fec).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_cafe, color: Color(0xFF137fec), size: 16),
          const SizedBox(width: 4),
          Text('Food & Drink', style: GoogleFonts.manrope(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }
}

class _ActionGrid extends StatelessWidget {
  const _ActionGrid();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _ActionChip(icon: Icons.edit_note, title: 'Add Note', subtitle: 'Write a memo...', iconColor: Color(0xFF137fec))),
        SizedBox(width: 16),
        Expanded(child: _ActionChip(icon: Icons.receipt_long, title: 'Receipt', subtitle: 'Attach photo', iconColor: Colors.pink)),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;

  const _ActionChip({required this.icon, required this.title, required this.subtitle, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1c242e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(backgroundColor: iconColor.withOpacity(0.1), child: Icon(icon, color: iconColor)),
          const SizedBox(height: 12),
          Text(title, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
          Text(subtitle, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}

class _HistoryContext extends StatelessWidget {
  const _HistoryContext();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1c242e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!)
      ),
      child: Row(
        children: [
          const CircleAvatar(backgroundColor: Color(0xFF2c3a4a), child: Icon(Icons.history, color: Colors.grey)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Previous Visit', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('Last visited 3 days ago', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
            ]),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.report_problem, color: Colors.red, size: 20),
        label: Text('Report an issue or dispute transaction', style: GoogleFonts.manrope(color: Colors.red, fontWeight: FontWeight.w600)),
      ),
    );
  }
}
