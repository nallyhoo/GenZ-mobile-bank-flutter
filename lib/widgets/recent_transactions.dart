
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    const cardDarkColor = Color(0xFF1c2127);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Transactions',
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.calendar_today, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const TransactionItem(
            icon: Icons.coffee,
            iconColor: Colors.brown,
            title: 'Starbucks Coffee',
            subtitle: 'Today, 8:45 AM',
            amount: '-\$4.50',
            amountColor: Colors.white,
          ),
          const SizedBox(height: 16),
          const TransactionItem(
            icon: Icons.account_balance,
            iconColor: Colors.blue,
            title: 'Transfer from Mom',
            subtitle: 'Yesterday, 10:20 PM',
            amount: '+\$100.00',
            amountColor: Colors.green,
          ),
          const SizedBox(height: 16),
          const TransactionItem(
            icon: Icons.local_taxi,
            iconColor: Colors.green,
            title: 'Grab Ride',
            subtitle: 'Oct 24, 6:30 PM',
            amount: '-\$2.50',
            amountColor: Colors.white,
          ),
        ],
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;

  const TransactionItem({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    const cardDarkColor = Color(0xFF1c2127);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardDarkColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.manrope(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.manrope(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            amount,
            style: GoogleFonts.manrope(
              color: amountColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
