import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutAndLegalScreen extends StatelessWidget {
  const AboutAndLegalScreen({super.key});

  // Style constants
  static const Color _backgroundColor = Color(0xFF101922);
  static const Color _surfaceColor = Color(0xFF1c252e);
  static const Color _primaryColor = Color(0xFF137fec);
  static const Color _textColor = Colors.white;
  static const Color _secondaryTextColor = Color(0xFF94a3b8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor.withOpacity(0.95),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _textColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('About & Legal', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textColor)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          _TrustBanner(),
          SizedBox(height: 24),
          _LegalDocumentsSection(),
          SizedBox(height: 24),
          _ConnectSection(),
          SizedBox(height: 24),
          _VersionFooter(),
        ],
      ),
    );
  }
}

class _TrustBanner extends StatelessWidget {
  const _TrustBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AboutAndLegalScreen._primaryColor.withOpacity(0.2)),
        gradient: const LinearGradient(
          colors: [Color(0xFF0A141D), AboutAndLegalScreen._backgroundColor],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white, boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)]),
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuB3N8anufFhBRkm7lG5J_Xo9n-NuWSfuXDyKAY3r9aHdBpaAcS3xSzovGV7ohMm8wEJjdN5venBv_LT0K5-HqQ1GcCk3Tc6dRhX55ao6ftAPKwyuxnb_qgsJmvit7Z_03btU-x247uOCoNwdRhxAEMJfJYG0nwI_IA2VL36xnZ8furvLVEsw2fzuam6H-Gxx1hDFzgfLPsEI84lbSg0VA9D4UWw4XQbOxGmOgC-ODTpIt73utEWbYG9Z81LOnMET02TgCPinAIuRAY',
              height: 64, width: 64, fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Regulated by the National\nBank of Cambodia',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: AboutAndLegalScreen._textColor, height: 1.3),
          ),
          const SizedBox(height: 8),
          Text(
            'We operate under the full supervision of the NBC. Your funds and data are protected by national banking security standards.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 14, color: AboutAndLegalScreen._secondaryTextColor, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _LegalDocumentsSection extends StatelessWidget {
  const _LegalDocumentsSection();

  @override
  Widget build(BuildContext context) {
    return _SectionContainer(
      title: 'Legal Documents',
      children: [
        _ListItem(icon: Icons.description, title: 'Terms of Service', onTap: () {}),
        _ListItem(icon: Icons.security, title: 'Privacy Policy', onTap: () {}),
        _ListItem(icon: Icons.gavel, title: 'Third-Party Licenses', onTap: () {}),
      ],
    );
  }
}

class _ConnectSection extends StatelessWidget {
  const _ConnectSection();

  @override
  Widget build(BuildContext context) {
    return _SectionContainer(
      title: 'Connect & Support',
      children: [
        _ListItem(icon: Icons.language, title: 'Visit Website', trailingIcon: Icons.open_in_new, onTap: () {}),
        _ListItem(icon: Icons.star, title: 'Rate us on App Store', onTap: () {}),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _SocialButton(icon: Icons.send, label: 'Telegram', color: Color(0xFF229ED9)),
              _SocialButton(icon: Icons.thumb_up, label: 'Facebook', color: Color(0xFF1877F2)),
              _SocialButton(icon: Icons.support_agent, label: 'Support', color: AboutAndLegalScreen._primaryColor),
            ],
          ),
        ),
      ],
    );
  }
}

class _VersionFooter extends StatelessWidget {
  const _VersionFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(height: 3, width: 48, decoration: BoxDecoration(color: AboutAndLegalScreen._surfaceColor, borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        Text(
          'GenZ Bank App v2.4.1 (Build 204)',
          style: GoogleFonts.inter(fontSize: 12, color: AboutAndLegalScreen._secondaryTextColor, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          '© 2023 GenZ Cambodia PLC. All rights reserved.',
          style: GoogleFonts.inter(fontSize: 10, color: Colors.grey[700]),
        ),
      ],
    );
  }
}

// --- Helper Widgets ---

class _SectionContainer extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionContainer({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: GoogleFonts.inter(color: AboutAndLegalScreen._secondaryTextColor, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.8),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AboutAndLegalScreen._surfaceColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: children.length,
            itemBuilder: (context, index) => children[index],
            separatorBuilder: (context, index) => const Divider(height: 1, color: AboutAndLegalScreen._backgroundColor),
          ),
        ),
      ],
    );
  }
}

class _ListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final IconData? trailingIcon;
  final VoidCallback onTap;

  const _ListItem({required this.icon, required this.title, this.trailingIcon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AboutAndLegalScreen._primaryColor.withOpacity(0.1),
                child: Icon(icon, size: 18, color: AboutAndLegalScreen._primaryColor),
              ),
              const SizedBox(width: 12),
              Text(title, style: GoogleFonts.inter(color: AboutAndLegalScreen._textColor, fontWeight: FontWeight.w500)),
              const Spacer(),
              Icon(trailingIcon ?? Icons.chevron_right, color: Colors.grey[600], size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SocialButton({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            width: 48, height: 48, 
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 24)),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.inter(fontSize: 10, color: AboutAndLegalScreen._secondaryTextColor, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
