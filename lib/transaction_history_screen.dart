import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF101922),
      body: Column(
        children: [
          _Header(),
          Expanded(child: _TransactionList()),
        ],
      ),
      floatingActionButton: _ExportFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: _BottomNavBar(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF1C2630),
        border: Border(bottom: BorderSide(color: Color(0xFF283039)))
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () {}),
              Text('Transaction History', style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              IconButton(icon: const Icon(Icons.more_vert, color: Colors.white), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 16),
          const _SearchBar(),
          const SizedBox(height: 16),
          const _FilterChips(),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: GoogleFonts.manrope(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Search transactions...',
        hintStyle: GoogleFonts.manrope(color: Colors.grey[500]),
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF111418),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          _FilterChip(label: 'Date', icon: Icons.keyboard_arrow_down, isSelected: true),
          _FilterChip(label: 'Type', icon: Icons.keyboard_arrow_down),
          _FilterChip(label: 'Amount', icon: Icons.keyboard_arrow_down),
          _FilterChip(label: 'Currency', icon: Icons.keyboard_arrow_down),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;\n  final IconData icon;\n  final bool isSelected;\n
  const _FilterChip({required this.label, required this.icon, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(label),
        labelStyle: GoogleFonts.manrope(
          color: isSelected ? Colors.white : Colors.grey[300],
          fontWeight: FontWeight.w600,
        ),
        avatar: Icon(icon, color: isSelected ? Colors.white : Colors.grey[300], size: 18),
        backgroundColor: isSelected ? const Color(0xFF137fec) : const Color(0xFF2c3a4a),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

class _TransactionList extends StatelessWidget {
  const _TransactionList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _DateHeader(date: 'Today'),
        _TransactionItem(icon: Icons.movie, color: Colors.red, title: 'Netflix', subtitle: 'Subscription • 10:42 AM', amount: '-\$12.00', currency: 'USD'),
        _TransactionItem(icon: Icons.account_balance, color: Colors.blue, title: 'ABA Bank Transfer', subtitle: 'Income • 09:15 AM', amount: '+\$50.00', currency: 'USD', isIncome: true),
        _TransactionItem(icon: Icons.local_cafe, color: Colors.orange, title: 'Brown Coffee', subtitle: 'Food & Drink • 08:30 AM', amount: '-12,000 ៛', currency: 'KHR'),
        _DateHeader(date: 'Yesterday'),
        _TransactionItem(icon: Icons.directions_car, color: Colors.green, title: 'Grab', subtitle: 'Transport • 06:45 PM', amount: '-\$4.50', currency: 'USD'),
        _TransactionItem(icon: Icons.shopping_bag, color: Colors.purple, title: 'Aeon Mall', subtitle: 'Shopping • 05:20 PM', amount: '-85,000 ៛', currency: 'KHR'),
        _DateHeader(date: 'Sep 24, 2023'),
        _TransactionItem(icon: Icons.water_drop, color: Colors.teal, title: 'Phnom Penh Water Supply', subtitle: 'Utilities • 10:00 AM', amount: '-25,400 ៛', currency: 'KHR'),
        _TransactionItem(icon: Icons.payments, color: Colors.indigo, title: 'Wing Transfer', subtitle: 'Transfer • 08:00 AM', amount: '-\$100.00', currency: 'USD'),
      ],
    );
  }
}

class _DateHeader extends StatelessWidget {
  final String date;\n  const _DateHeader({required this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(date.toUpperCase(), style: GoogleFonts.manrope(color: Colors.grey[500], fontWeight: FontWeight.bold, letterSpacing: 1, fontSize: 12)),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final IconData icon;\n  final Color color;\n  final String title;\n  final String subtitle;\n  final String amount;\n  final String currency;\n  final bool isIncome;\n
  const _TransactionItem({required this.icon, required this.color, required this.title, required this.subtitle, required this.amount, required this.currency, this.isIncome = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(radius: 24, backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(amount, style: GoogleFonts.manrope(color: isIncome ? Colors.green[400] : Colors.white, fontWeight: FontWeight.bold)),
            Text(currency, style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 12)),
          ]),
        ],
      ),
    );
  }
}

class _ExportFab extends StatelessWidget {
  const _ExportFab();

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {},
      label: Text('Export', style: GoogleFonts.manrope(fontWeight: FontWeight.bold)),
      icon: const Icon(Icons.ios_share),
      backgroundColor: const Color(0xFF137fec),
      foregroundColor: Colors.white,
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
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', false, context),
          _buildNavItem(Icons.history, 'History', true, context),
          const SizedBox(width: 56), // The notch
          _buildNavItem(Icons.credit_card, 'Cards', false, context),
          _buildNavItem(Icons.person, 'Profile', false, context),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, BuildContext context) {
    final color = isActive ? Theme.of(context).primaryColor : Colors.grey[400];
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
            Text(label, style: GoogleFonts.manrope(color: color, fontSize: 12, fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}
