import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  // State variables for the switches
  bool _allowNotifications = true;
  final bool _loginAlerts = true; // Disabled
  bool _passwordChanges = true;
  bool _moneySent = true;
  bool _moneyReceived = true;
  bool _billPayments = false;
  bool _partnerDiscounts = false;
  bool _productUpdates = true;

  // Style constants
  static const Color _backgroundColor = Color(0xFF101922);
  static const Color _surfaceColor = Color(0xFF1A2633);
  static const Color _primaryColor = Color(0xFF137fec);
  static const Color _textColor = Colors.white;
  static const Color _secondaryTextColor = Color(0xFF94a3b8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor.withOpacity(0.8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _textColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textColor),
        ),
        centerTitle: true,
      ),
      body: Opacity(
        opacity: _allowNotifications ? 1.0 : 0.6,
        child: AbsorbPointer(
          absorbing: !_allowNotifications,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            children: [
              _buildMasterSwitch(),
              const SizedBox(height: 32),
              _buildSection(
                icon: Icons.shield_lock,
                title: 'Security Updates',
                children: [
                  _buildToggleItem(
                    'Login Alerts',
                    'Get notified when someone logs in from a new device.',
                    _loginAlerts,
                    (value) {},
                    isDisabled: true,
                  ),
                  _buildToggleItem(
                    'Password Changes',
                    'Alerts for password resets or updates.',
                    _passwordChanges,
                    (value) => setState(() => _passwordChanges = value),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _buildSection(
                icon: Icons.payments,
                title: 'Transaction Alerts',
                children: [
                  _buildToggleItem(
                    'Money Sent',
                    'When I transfer funds to others.',
                    _moneySent,
                    (value) => setState(() => _moneySent = value),
                  ),
                  _buildToggleItem(
                    'Money Received',
                    'When money hits my account.',
                    _moneyReceived,
                    (value) => setState(() => _moneyReceived = value),
                  ),
                  _buildBillPaymentItem(),
                ],
              ),
              const SizedBox(height: 32),
              _buildSection(
                icon: Icons.local_offer,
                title: 'Promotions',
                children: [
                  _buildToggleItem(
                    'Partner Discounts',
                    'Exclusive deals from our partner merchants.',
                    _partnerDiscounts,
                    (value) => setState(() => _partnerDiscounts = value),
                  ),
                   _buildToggleItem(
                    'Product Updates',
                    'News about new app features.',
                    _productUpdates,
                    (value) => setState(() => _productUpdates = value),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              TextButton(
                onPressed: () {},
                child: const Text('Reset to default settings', style: TextStyle(color: _primaryColor)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMasterSwitch() {
    return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: _buildToggleRow(
          icon: Icons.notifications_active,
          title: 'Allow Notifications',
          subtitle: 'Turn off to silence all alerts',
          value: _allowNotifications,
          onChanged: (value) => setState(() => _allowNotifications = value),
        ));
  }

  Widget _buildSection({required IconData icon, required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Row(
            children: [
              Icon(icon, color: _primaryColor, size: 16),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: GoogleFonts.inter(color: _secondaryTextColor, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 0.8),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: _surfaceColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: children.length,
            itemBuilder: (context, index) => children[index],
            separatorBuilder: (context, index) => const Divider(height: 1, color: Color(0xFF101922)),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleItem(String title, String subtitle, bool value, ValueChanged<bool> onChanged, {bool isDisabled = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(color: _textColor, fontWeight: FontWeight.w500, fontSize: 15)),
                const SizedBox(height: 4),
                Text(subtitle, style: GoogleFonts.inter(color: _secondaryTextColor, fontSize: 13, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch(value: value, onChanged: isDisabled ? null : onChanged, activeThumbColor: _primaryColor),
        ],
      ),
    );
  }

  Widget _buildToggleRow({required IconData icon, required String title, required String subtitle, required bool value, required ValueChanged<bool> onChanged}) {
     return Row(
      children: [
        CircleAvatar(backgroundColor: _primaryColor.withOpacity(0.1), child: Icon(icon, color: _primaryColor)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(color: _textColor, fontWeight: FontWeight.bold, fontSize: 16)),
              Text(subtitle, style: GoogleFonts.inter(color: _secondaryTextColor, fontSize: 13)),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged, activeThumbColor: _primaryColor),
      ],
    );
  }
  
  Widget _buildBillPaymentItem() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text('Bill Payments', style: GoogleFonts.inter(color: _textColor, fontWeight: FontWeight.w500, fontSize: 15))),
              Switch(value: _billPayments, onChanged: (v) => setState(() => _billPayments = v), activeThumbColor: _primaryColor)
            ],
          ),
          const SizedBox(height: 12),
          AnimatedCrossFade(
            firstChild: Row(
              children: [
                _buildChannelChip('SMS', false),
                _buildChannelChip('Push', true),
              ],
            ),
            secondChild: Container(),
            crossFadeState: _billPayments ? CrossFadeState.showFirst : CrossFadeState.showSecond, 
            duration: const Duration(milliseconds: 200)
          )
        ],
      ),
    );
  }

  Widget _buildChannelChip(String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isActive ? _primaryColor.withOpacity(0.2) : _backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isActive ? _primaryColor.withOpacity(0.2) : Colors.grey[700]!)
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: isActive ? _primaryColor : _secondaryTextColor, fontWeight: FontWeight.w500)),
    );
  }
}
