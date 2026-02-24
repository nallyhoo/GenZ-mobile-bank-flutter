import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BillPaymentCategoriesScreen extends StatelessWidget {
  const BillPaymentCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text('Bill Payment', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SearchBar(),
            SizedBox(height: 24),
            _RecentPayments(),
            SizedBox(height: 24),
            _CategoriesGrid(),
            SizedBox(height: 24),
            _PromoBanner(),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    const primaryColor = Color(0xFF137fec);

    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Search billers (e.g., EDC, Smart)...',
        hintStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        filled: true,
        fillColor: surfaceDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor),
        ),
      ),
    );
  }
}

class _RecentPayments extends StatelessWidget {
  const _RecentPayments();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent', style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            TextButton(onPressed: () {}, child: const Text('View All')),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _RecentBiller(icon: Icons.electric_bolt, name: 'EDC', gradient: [Colors.yellow, Colors.orange]),
              _RecentBiller(icon: Icons.water_drop, name: 'PPWSA', gradient: [Colors.blue, Colors.cyan]),
              _RecentBiller(icon: Icons.wifi, name: 'Smart', gradient: [Colors.green, Colors.teal]),
              _RecentBiller(icon: Icons.school, name: 'ACE', gradient: [Colors.purple, Colors.indigo]),
              _AddNewBiller(),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecentBiller extends StatelessWidget {
  final IconData icon;
  final String name;
  final List<Color> gradient;

  const _RecentBiller({required this.icon, required this.name, required this.gradient});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
              shape: BoxShape.circle,
              border: Border.all(color: backgroundDark, width: 2),
            ),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 8),
          Text(name, style: GoogleFonts.manrope(color: Colors.grey[400])),
        ],
      ),
    );
  }
}

class _AddNewBiller extends StatelessWidget {
  const _AddNewBiller();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: surfaceDark,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey[700]!, style: BorderStyle.solid, width: 2),
          ),
          child: Icon(Icons.add, color: Colors.grey[500], size: 32),
        ),
        const SizedBox(height: 8),
        Text('Add New', style: GoogleFonts.manrope(color: Colors.grey[400])),
      ],
    );
  }
}

class _CategoriesGrid extends StatelessWidget {
  const _CategoriesGrid();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Categories', style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: const [
            _CategoryCard(title: 'Electricity', subtitle: 'EDC', icon: Icons.electric_bolt, gradient: [Color(0xFFFACC15), Color(0xFFF97316)]),
            _CategoryCard(title: 'Water', subtitle: 'PPWSA, SRWSA', icon: Icons.water_drop, gradient: [Color(0xFF60A5FA), Color(0xFF22D3EE)]),
            _CategoryCard(title: 'Internet & TV', subtitle: 'Smart, Cellcard, Ezecom', icon: Icons.router, gradient: [Color(0xFF4ADE80), Color(0xFF10B981)]),
            _CategoryCard(title: 'Insurance', subtitle: 'Manulife, Forte, AIA', icon: Icons.health_and_safety, gradient: [Color(0xFFF87171), Color(0xFFEC4899)]),
            _CategoryCard(title: 'Education', subtitle: 'ACE, RUPP, PUC', icon: Icons.school, gradient: [Color(0xFFC084FC), Color(0xFF6366F1)]),
            _CategoryCard(title: 'Real Estate', subtitle: 'Borey, Condo Fees', icon: Icons.apartment, gradient: [Color(0xFF2DD4BF), Color(0xFF22D3EE)]),
            _CategoryCard(title: 'Public Service', subtitle: 'Tax, Passport', icon: Icons.local_police, gradient: [Color(0xFF9CA3AF), Color(0xFF6B7280)]),
            _CategoryCard(title: 'Subscriptions', subtitle: 'Netflix, Spotify', icon: Icons.subscriptions, gradient: [Color(0xFFF472B6), Color(0xFFEC4899)]),
          ],
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final List<Color> gradient;

  const _CategoryCard({required this.title, required this.subtitle, required this.icon, required this.gradient});

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[600]),
            ],
          ),
          const Spacer(),
          Text(title, style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text(subtitle, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}


class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor.withOpacity(0.2), primaryColor.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text('Get 5% Cashback', style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.bold, color: primaryColor)),
          const SizedBox(height: 4),
          Text('On your first electricity bill payment with ABA Pay.', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}


class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF1c2127);
    const primaryColor = Color(0xFF137fec);

    return BottomNavigationBar(
      backgroundColor: backgroundDark,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: primaryColor,
      unselectedItemColor: Colors.grey[500],
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Payments'),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
      currentIndex: 1, // Set Payments as selected
    );
  }
}
