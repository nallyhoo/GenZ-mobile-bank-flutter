import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ScheduledPaymentsScreen extends StatelessWidget {
  const ScheduledPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);
    const primaryColor = Color(0xFF137fec);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text('Scheduled Payments', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: const Column(
        children: [
          _SummaryCard(),
          SizedBox(height: 16),
          _FilterTabs(),
          SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeader(title: 'Upcoming'),
                  SizedBox(height: 8),
                  _PaymentItem(
                    icon: Icons.sync, iconColor: primaryColor,
                    title: 'Mom - ABA Bank', subtitle: 'Monthly', nextPayment: 'Next: Nov 01',
                    amount: '\$200.00', status: 'Active', statusColor: Colors.green,
                     avatar: CircleAvatar(backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBcledaBFKxQNJ5C-CZgA1NaOGvCoILvhdS4BQEF4q2ya7qR3lUesAQxgerlaAhQUbrMeiV1vxVq3JIBv0xvMkhZvbWzNv17HGrL2aMDxBfSwRDw0ZKDs-RGmOjd23jYkCyFhUk-LIPJunYyEHw7zLn1Uq6EENt-RgbF2dBoy9cnBHGJ6yZN93PNT8CIVPyIHQoUt4X4vBgLIBvLBndycneg5pcP8-CWC-5ug-mwyJ2PQ2AvC2jzFUvrcJpDKDgfoBeySwZ_6ApMNc'))
                  ),
                   _PaymentItem(
                    icon: Icons.sync, iconColor: primaryColor,
                    title: 'Smart Axiata', subtitle: 'Weekly', nextPayment: 'Next: Oct 28',
                    amount: '\$10.00', status: 'Active', statusColor: Colors.green,
                    avatar: CircleAvatar(backgroundColor: Colors.green, child: Text('S', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), 
                  ),
                  _PaymentItem(
                    icon: Icons.sync, iconColor: primaryColor,
                    title: 'PP Water Supply', subtitle: 'Monthly', nextPayment: 'Next: Nov 05',
                    amount: '\$12.50', status: 'Pending', statusColor: Colors.orange,
                    avatar: CircleAvatar(backgroundColor: Colors.blue, child: Icon(Icons.water_drop, color: Colors.white)),
                  ),
                   _PaymentItem(
                    icon: Icons.pause, iconColor: Colors.grey,
                    title: 'Netflix', subtitle: 'Monthly', nextPayment: 'Paused',
                    amount: '\$9.99', status: null,
                    avatar: CircleAvatar(backgroundColor: Colors.red, child: Text('N', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), 
                  ),
                  SizedBox(height: 16),
                  _SectionHeader(title: 'Completed'),
                   _PaymentItem(
                    icon: Icons.check_circle, iconColor: Colors.grey,
                    title: 'EDC Electric', subtitle: 'Paid Oct 15', nextPayment: null,
                    amount: '\$250.00', status: 'Paid', statusColor: Colors.grey,
                    avatar: CircleAvatar(backgroundColor: Colors.orange, child: Icon(Icons.bolt, color: Colors.white)),
                  ),
                ], 
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: primaryColor,
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF137fec), Color(0xFF2563eb)]),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Monthly Scheduled', style: TextStyle(color: Colors.white70, fontSize: 14)),
            SizedBox(height: 4),
            Text('\$482.50 USD', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                Chip(label: Text('Active', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)), backgroundColor: Colors.white24, padding: EdgeInsets.zero),
                SizedBox(width: 8),
                Text('Next payment in 2 days', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _FilterTabs extends StatefulWidget {
  const _FilterTabs();

  @override
  State<_FilterTabs> createState() => _FilterTabsState();
}

class _FilterTabsState extends State<_FilterTabs> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFF1c242d),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            _buildTab(0, 'All'),
            _buildTab(1, 'Transfers'),
            _buildTab(2, 'Bills'),
          ], 
        ),
      ),
    );
  }

  Widget _buildTab(int index, String text) {
    final isSelected = index == _selectedIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF2c3a4a) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(text, textAlign: TextAlign.center, style: TextStyle(color: isSelected ? Colors.white : Colors.grey[400], fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title.toUpperCase(), style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const Text('Sort by Date', style: TextStyle(color: Color(0xFF137fec), fontSize: 12, fontWeight: FontWeight.bold)),
        ], 
      ),
    );
  }
}

class _PaymentItem extends StatelessWidget {
  final IconData icon;\n  final Color iconColor;\n  final String title;\n  final String subtitle;\n  final String? nextPayment;\n  final String amount;\n  final String? status;\n  final Color? statusColor;\n  final Widget avatar;\n
  const _PaymentItem({required this.icon, required this.iconColor, required this.title, required this.subtitle, this.nextPayment, required this.amount, this.status, this.statusColor, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Container(
       padding: const EdgeInsets.all(12),
       margin: const EdgeInsets.symmetric(vertical: 4),
       decoration: BoxDecoration(
        color: const Color(0x801c242d), // slate-800/50
        borderRadius: BorderRadius.circular(16)
       ),
       child: Row(
        children: [\n          Stack(\n            clipBehavior: Clip.none,\n            children: [\n              avatar, \n              Positioned(\n                bottom: -2, right: -2, \n                child: Container(\n                  padding: const EdgeInsets.all(2), \n                  decoration: BoxDecoration(color: iconColor, shape: BoxShape.circle, border: Border.all(color: const Color(0xFF101922), width: 2)),\n                  child: Icon(icon, color: Colors.white, size: 10), \n                )\n              )\n            ]\n          ),\n          const SizedBox(width: 12),\n          Expanded(\n            child: Column(\n              crossAxisAlignment: CrossAxisAlignment.start, \n              children: [\n                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),\n                const SizedBox(height: 4),\n                Row(\n                  children: [\n                    Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),\n                    if(nextPayment != null) ...[\n                      const Text(' • ', style: TextStyle(color: Colors.grey, fontSize: 12)),\n                      Text(nextPayment!, style: const TextStyle(color: Color(0xFF137fec), fontSize: 12, fontWeight: FontWeight.w600)),\n                    ]\n                  ],\n                )\n              ],\n            ), \n          ),\n          Column(\n            crossAxisAlignment: CrossAxisAlignment.end,\n            children: [\n              Text(amount, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),\n              if (status != null) ...[\n                const SizedBox(height: 4),\n                Chip(label: Text(status!, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)), backgroundColor: statusColor?.withOpacity(0.2), padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),  \n              ]\n            ],\n          )\n        ],\n       ),  \n    );\n  }\n}

class _BottomNavBar extends StatelessWidget {\n  const _BottomNavBar();\n
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(\n      backgroundColor: const Color(0xFF101922),\n      type: BottomNavigationBarType.fixed,\n      selectedItemColor: const Color(0xFF137fec),\n      unselectedItemColor: Colors.grey[600],\n      showUnselectedLabels: true,\n      selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),\n      unselectedLabelStyle: const TextStyle(fontSize: 10),\n      items: const [\n        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),\n        BottomNavigationBarItem(icon: Icon(Icons.credit_card), label: 'Payments'),\n        BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Schedule'),\n        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),\n      ],\n      currentIndex: 2, // Highlight Schedule\n    );\n  }\n}\n
