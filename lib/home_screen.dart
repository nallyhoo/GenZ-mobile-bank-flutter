import 'package:flutter/material.dart';
import 'package:myapp/bill_payment_receipt_screen.dart';
import 'package:myapp/card_security_details_screen.dart';
import 'package:myapp/card_settings_screen.dart';
import 'package:myapp/order_physical_card_screen.dart';
import 'package:myapp/redeem_rewards_screen.dart';
import 'package:myapp/referral_screen.dart';
import 'package:myapp/rewards_hub_screen.dart';
import 'package:myapp/savings_goals_screen.dart';
import 'package:myapp/spending_analytics_screen.dart';
import 'package:myapp/transaction_details_screen.dart';
import 'package:myapp/transaction_history_screen.dart';
import 'package:myapp/fixed_deposit_screen.dart';
import 'package:myapp/round_up_savings_screen.dart';
import 'package:myapp/profile_screen.dart';
import 'package:myapp/security_settings_screen.dart';
import 'package:myapp/linked_accounts_screen.dart';
import 'package:myapp/help_and_support_screen.dart';
import 'package:myapp/language_settings_screen.dart';
import 'package:myapp/notification_settings_screen.dart';
import 'package:myapp/about_and_legal_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Screens'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Bill Payment Receipt Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BillPaymentReceiptScreen())),
          ),
          ListTile(
            title: const Text('Card Security Details Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CardSecurityDetailsScreen())),
          ),
          ListTile(
            title: const Text('Card Settings Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CardSettingsScreen())),
          ),
          ListTile(
            title: const Text('Order Physical Card Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderPhysicalCardScreen())),
          ),
          ListTile(
            title: const Text('Transaction History Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TransactionHistoryScreen())),
          ),
          ListTile(
            title: const Text('Transaction Details Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TransactionDetailsScreen())),
          ),
          ListTile(
            title: const Text('Spending Analytics Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpendingAnalyticsScreen())),
          ),
          ListTile(
            title: const Text('Rewards Hub Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RewardsHubScreen())),
          ),
           ListTile(
            title: const Text('Redeem Rewards Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RedeemRewardsScreen())),
          ),
           ListTile(
            title: const Text('Referral Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReferralScreen())),
          ),
          ListTile(
            title: const Text('Savings Goals Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SavingsGoalsScreen())),
          ),
          ListTile(
            title: const Text('Fixed Deposit Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FixedDepositScreen())),
          ),
          ListTile(
            title: const Text('Round-Up Savings Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RoundUpSavingsScreen())),
          ),
          ListTile(
            title: const Text('Profile Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
          ),
          ListTile(
            title: const Text('Security Settings Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SecuritySettingsScreen())),
          ),
          ListTile(
            title: const Text('Linked Accounts Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LinkedAccountsScreen())),
          ),
          ListTile(
            title: const Text('Help and Support Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpAndSupportScreen())),
          ),
           ListTile(
            title: const Text('Language Settings Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageSettingsScreen())),
          ),
          ListTile(
            title: const Text('Notification Settings Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationSettingsScreen())),
          ),
          ListTile(
            title: const Text('About & Legal Screen'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutAndLegalScreen())),
          ),
        ],
      ),
    );
  }
}
