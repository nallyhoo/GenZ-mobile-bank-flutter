import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Home', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 16),
            ),
            Text(
              'John Doe',
              style: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF137fec),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Balance',
                    style: GoogleFonts.manrope(color: Colors.white.withOpacity(0.8), fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$1,234.56',
                    style: GoogleFonts.manrope(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionItem(context, Icons.send, 'Send'),
                _buildActionItem(context, Icons.receipt, 'Request'),
                _buildActionItem(context, Icons.scanner, 'Scan'),
                _buildActionItem(context, Icons.more_horiz, 'More'),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Recent Transactions',
              style: GoogleFonts.manrope(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildTransactionItem(
              context,
              icon: Icons.shopping_bag,
              title: 'Shopping',
              subtitle: 'Amazon',
              amount: '-\$54.21',
              color: Colors.orange,
            ),
            _buildTransactionItem(
              context,
              icon: Icons.fastfood,
              title: 'Food',
              subtitle: 'McDonald\'s',
              amount: '-\$12.50',
              color: Colors.red,
            ),
             _buildTransactionItem(
              context,
              icon: Icons.receipt_long,
              title: 'Salary',
              subtitle: 'From work',
              amount: '+\$2500.00',
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey[850],
          child: Icon(icon, color: const Color(0xFF137fec), size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.manrope(color: Colors.white)),
      ],
    );
  }

  Widget _buildTransactionItem(BuildContext context, {required IconData icon, required String title, required String subtitle, required String amount, required Color color}) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: GoogleFonts.manrope(color: Colors.grey[400])),
      trailing: Text(amount, style: GoogleFonts.manrope(color: amount.startsWith('-') ? Colors.red : Colors.green, fontWeight: FontWeight.bold)),
    );
  }
}
