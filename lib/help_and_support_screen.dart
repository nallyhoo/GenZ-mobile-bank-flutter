import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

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
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  children: const [
                    _GreetingSection(),
                    SizedBox(height: 24),
                    _SearchBar(),
                    SizedBox(height: 24),
                    _PrimaryActions(),
                    SizedBox(height: 24),
                    _FAQSection(),
                    SizedBox(height: 24),
                    _SafetyNotice(),
                    SizedBox(height: 120), // For bottom button
                  ],
                ),
              ),
            ],
          ),
          const _FloatingFooter(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.arrow_back, color: Colors.white)),
            Text('Help & Support', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(width: 48), // To balance the back button
          ],
        ),
      ),
    );
  }
}

class _GreetingSection extends StatelessWidget {
  const _GreetingSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.support_agent, color: Color(0xFF137fec), size: 48),
        const SizedBox(height: 16),
        Text('Hello! How can we\nhelp you today?', 
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2)
        ),
        const SizedBox(height: 8),
        Text('សួស្តី! តើពួកយើងអាចជួយអ្នកបានអ្វីខ្លះ?', style: GoogleFonts.notoSansKhmer(color: Colors.grey[400], fontSize: 14)),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search topics or keywords...',
        hintStyle: GoogleFonts.inter(color: Colors.grey[500]),
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF1e2832),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16)
      ),
      style: GoogleFonts.inter(color: Colors.white),
    );
  }
}

class _PrimaryActions extends StatelessWidget {
  const _PrimaryActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildActionButton(
          context,
          icon: Icons.chat_bubble,
          text: 'Start Live Chat',
          khmerText: 'ជជែកជាមួយបុគ្គលិក',
          color: const Color(0xFF137fec),
        ),
        const SizedBox(height: 12),
        _buildActionButton(
          context,
          icon: Icons.send,
          text: 'Telegram Support',
          khmerText: 'សេវាបម្រើអតិថិជនតាមតេឡេក្រាម',
          color: const Color(0xFF229ED9),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, {required IconData icon, required String text, required String khmerText, required Color color}) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
      label: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Text(khmerText, style: GoogleFonts.notoSansKhmer(color: Colors.white.withOpacity(0.8), fontSize: 12)),
          ],
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.centerLeft,
      ),
    );
  }
}

class _FAQSection extends StatelessWidget {
  const _FAQSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Common Questions', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('View All', style: GoogleFonts.inter(color: const Color(0xFF137fec), fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: ['All', 'Transfers', 'Account', 'Security'].map((e) => _CategoryChip(text: e, isSelected: e == 'All')).toList(),
          ),
        ),
        const SizedBox(height: 16),
        _buildFAQItem('How to reset PIN?', 'របៀបប្តូរលេខកូដសម្ងាត់?', Icons.lock_reset, Colors.orange),
        _buildFAQItem('Transaction limits', 'ដែនកំណត់ប្រតិបត្តិការ', Icons.payments, Colors.green),
        _buildFAQItem('Card Activation', 'ការបើកដំណើរការកាត', Icons.credit_card, Colors.purple),
      ],
    );
  }

  Widget _buildFAQItem(String title, String subtitle, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1e2832),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
                Text(subtitle, style: GoogleFonts.notoSansKhmer(color: Colors.grey[400], fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String text;
  final bool isSelected;

  const _CategoryChip({required this.text, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(text),
        selected: isSelected,
        onSelected: (selected) {},
        backgroundColor: const Color(0xFF1e2832),
        selectedColor: const Color(0xFF137fec),
        labelStyle: GoogleFonts.inter(
          color: isSelected ? Colors.white : Colors.grey[300],
          fontWeight: FontWeight.w600
        ),
        shape: StadiumBorder(side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey[700]!)),
      ),
    );
  }
}

class _SafetyNotice extends StatelessWidget {
  const _SafetyNotice();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1e2832),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.security, color: Colors.amber, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Security Tip', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('GenZ Bank will never ask for your PIN, OTP, or Password via phone or SMS.', style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 12, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingFooter extends StatelessWidget {
  const _FloatingFooter();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color(0xFF101922), const Color(0xFF101922).withOpacity(0)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const CircleAvatar(backgroundColor: Colors.green, radius: 20, child: Icon(Icons.call, color: Colors.white)),
          label: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('+855 12 345 678', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                  Text('Call Center / មជ្ឈមណ្ឌលហៅទូរស័ព្ទ', style: GoogleFonts.notoSansKhmer(color: Colors.grey[400], fontSize: 12)),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                child: const Text('24/7', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 10)),
              )
            ],
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1e2832),
            padding: const EdgeInsets.only(left: 8, right: 16, top: 8, bottom: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            minimumSize: const Size(double.infinity, 72)
          ),
        ),
      ),
    );
  }
}
