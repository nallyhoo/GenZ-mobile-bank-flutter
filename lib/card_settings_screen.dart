import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardSettingsScreen extends StatelessWidget {
  const CardSettingsScreen({super.key});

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
        title: Text('Card Controls', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CardPreview(),
            SizedBox(height: 24),
            _SecuritySettings(),
            SizedBox(height: 24),
            _SpendingLimits(),
            SizedBox(height: 24),
            _QuickActionsFooter(),
          ],
        ),
      ),
    );
  }
}

class _CardPreview extends StatelessWidget {
  const _CardPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 192,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF1f2937), Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Current Balance', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12, letterSpacing: 1)),
                  const SizedBox(height: 4),
                  Text('\$2,450.00', style: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              Text('VISA', style: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('•••• •••• •••• 4291', style: GoogleFonts.sourceCodePro(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              Text('12/28', style: GoogleFonts.sourceCodePro(color: Colors.grey[400], fontSize: 14)),
            ],
          )
        ],
      ),
    );
  }
}

class _SecuritySettings extends StatelessWidget {
  const _SecuritySettings();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(title: 'Security & Access'),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1C2630),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _SettingsTile(icon: Icons.ac_unit, title: 'Freeze Card', subtitle: 'Temporarily disable all transactions', iconColor: Colors.blue, switchValue: false, onChanged: (val){}),
              const Divider(color: Color(0xFF101922), height: 1),
              _SettingsTile(icon: Icons.shopping_cart, title: 'Online Payments', subtitle: 'Allow internet transactions', iconColor: Colors.purple, switchValue: true, onChanged: (val){}),
              const Divider(color: Color(0xFF101922), height: 1),
              _SettingsTile(icon: Icons.public, title: 'International Usage', subtitle: 'Enable spending abroad', iconColor: Colors.teal, switchValue: false, onChanged: (val){}),
            ],
          ),
        )
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool switchValue;
  final Function(bool) onChanged;

  const _SettingsTile({
    required this.icon, 
    required this.iconColor, 
    required this.title, 
    required this.subtitle, 
    required this.switchValue, 
    required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: iconColor.withOpacity(0.1),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 2),
                Text(subtitle, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
              ],
            )
          ),
          Switch(
            value: switchValue, 
            onChanged: onChanged,
            activeThumbColor: const Color(0xFF137fec),
            activeTrackColor: const Color(0xFF137fec).withOpacity(0.5),
            inactiveThumbColor: Colors.grey[300],
            inactiveTrackColor: Colors.grey[700],
          ),
        ],
      ),
    );
  }
}

class _SpendingLimits extends StatelessWidget {
  const _SpendingLimits();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const _SectionHeader(title: 'Spending Limits'),
            Text('Reset to Default', style: GoogleFonts.manrope(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 8),
        const _LimitSlider(icon: Icons.local_atm, title: 'Daily ATM Limit', value: 500, max: 1000, displayValue: '\$500'),
        const SizedBox(height: 12),
        const _LimitSlider(icon: Icons.point_of_sale, title: 'POS Limit', value: 2000, max: 3000, displayValue: '\$2,000'),
      ],
    );
  }
}

class _LimitSlider extends StatelessWidget {
  final IconData icon;
  final String title;
  final double value;
  final double max;
  final String displayValue;

  const _LimitSlider({required this.icon, required this.title, required this.value, required this.max, required this.displayValue});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2630),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.grey[400]),
                  const SizedBox(width: 8),
                  Text(title, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.w600)),
                ],
              ),
              Text(displayValue, style: GoogleFonts.manrope(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          const SizedBox(height: 12),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4.0,
              trackShape: const RoundedRectSliderTrackShape(),
              activeTrackColor: const Color(0xFF137fec),
              inactiveTrackColor: Colors.grey[700],
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12.0),
              thumbColor: Colors.white,
              overlayColor: const Color(0xFF137fec).withOpacity(0.4),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 24.0),
            ),
            child: Slider(
              value: value,
              min: 0,
              max: max,
              onChanged: (value) {},
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\$0', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
              Text('\$${max.toInt()}', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionsFooter extends StatelessWidget {
  const _QuickActionsFooter();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _ActionChip(icon: Icons.lock_reset, label: 'Change PIN', color: Colors.grey.shade300)),
        const SizedBox(width: 16),
        Expanded(child: _ActionChip(icon: Icons.report_problem, label: 'Report Issue', color: Colors.red.shade400)),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _ActionChip({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2630),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 8),
          Text(label, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.w600)),
        ],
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
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
      ),
    );
  }
}
