import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SecuritySettingsScreen extends StatefulWidget {
  const SecuritySettingsScreen({super.key});

  @override
  State<SecuritySettingsScreen> createState() => _SecuritySettingsScreenState();
}

class _SecuritySettingsScreenState extends State<SecuritySettingsScreen> {
  bool _faceIdEnabled = true;
  bool _twoFactorEnabled = false;

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const backgroundColor = Color(0xFF101922);
    const surfaceColor = Color(0xFF18232e);
    const textColor = Color(0xFFf1f5f9);
    const secondaryTextColor = Color(0xFF94a3b8);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor.withOpacity(0.9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Security Settings',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Login Access Section
            _buildSectionHeader('Login Access', secondaryTextColor),
            const SizedBox(height: 8),
            _buildCard([
              _buildToggleItem(
                'Face ID / Fingerprint',
                null,
                Icons.face,
                _faceIdEnabled,
                (value) => setState(() => _faceIdEnabled = value),
                primaryColor,
                textColor
              ),
              _buildToggleItem(
                'Two-Factor Auth',
                'SMS code required for new logins',
                Icons.security,
                _twoFactorEnabled,
                (value) => setState(() => _twoFactorEnabled = value),
                primaryColor,
                textColor,
                secondaryTextColor,
              ),
            ], surfaceColor, hasDivider: true),

            const SizedBox(height: 24),

            // Credentials Section
            _buildSectionHeader('Credentials', secondaryTextColor),
            const SizedBox(height: 8),
            _buildCard([
              _buildNavigationItem('Change 6-Digit PIN', Icons.lock_reset, primaryColor, textColor)
            ], surfaceColor),

            const SizedBox(height: 24),

            // Active Sessions Section
            _buildSectionHeader('Active Sessions', secondaryTextColor, action: 'Manage Devices', primaryColor: primaryColor),
            const SizedBox(height: 8),
            _buildCard([
              _buildDeviceItem('iPhone 15 Pro', 'Phnom Penh, KH • Just now', Icons.smartphone, isCurrent: true),
              _buildDeviceItem('iPad Air', 'Siem Reap, KH • 2h ago', Icons.tablet_mac),
              _buildDeviceItem('Windows PC', 'Phnom Penh, KH • Yesterday', Icons.desktop_windows),
            ], surfaceColor),

            const SizedBox(height: 24),
            
            // Danger Zone
            _buildDangerButton('Log out of all other devices'),
            
            const SizedBox(height: 24),
            
            // Footer help
            _buildFooterHelp(primaryColor),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color, {String? action, Color? primaryColor}) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 8.0, right: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title.toUpperCase(), style: GoogleFonts.inter(color: color, fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.8)),
          if (action != null)
            Text(action, style: GoogleFonts.inter(color: primaryColor, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildCard(List<Widget> children, Color surfaceColor, {bool hasDivider = false}) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: hasDivider
            ? children.expand((widget) => [widget, if (widget != children.last) Divider(height: 1, color: Colors.white.withOpacity(0.1))]).toList()
            : children,
      ),
    );
  }

  Widget _buildToggleItem(String title, String? subtitle, IconData icon, bool value, ValueChanged<bool> onChanged, Color primaryColor, Color textColor, [Color? secondaryTextColor]) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: primaryColor.withOpacity(0.1),
            child: Icon(icon, color: primaryColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500)),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle, style: GoogleFonts.inter(color: secondaryTextColor ?? textColor.withOpacity(0.7), fontSize: 12)),
                ]
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: primaryColor,
            inactiveThumbColor: Colors.grey[300],
            inactiveTrackColor: Colors.grey[700],
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem(String title, IconData icon, Color primaryColor, Color textColor) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: primaryColor.withOpacity(0.1),
              child: Icon(icon, color: primaryColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: GoogleFonts.inter(color: textColor, fontWeight: FontWeight.w500))),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceItem(String name, String location, IconData icon, {bool isCurrent = false}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF101922),
              borderRadius: BorderRadius.circular(8)
            ),
            child: Icon(icon, color: Colors.grey[400], size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.w500, color: const Color(0xFFf1f5f9))),
                    if (isCurrent)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: Colors.green.withOpacity(0.3))
                        ),
                        child: Row(
                          children: [
                             Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                            const SizedBox(width: 4),
                            Text('Current', style: GoogleFonts.inter(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )
                    else
                      Text('Revoke', style: GoogleFonts.inter(color: Colors.red[400], fontSize: 12, fontWeight: FontWeight.w500)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: Colors.grey[500]),
                    const SizedBox(width: 4),
                    Text(location, style: GoogleFonts.inter(color: Colors.grey[500], fontSize: 12)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

   Widget _buildDangerButton(String text) {
    return OutlinedButton.icon(
      icon: const Icon(Icons.logout),
      label: Text(text),
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.red[400],
        minimumSize: const Size(double.infinity, 48),
        side: BorderSide(color: Colors.red.withOpacity(0.3)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildFooterHelp(Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Text.rich(
        TextSpan(
          style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 12),
          children: [
            const TextSpan(text: 'If you notice any suspicious activity, please change your PIN immediately or '),
            TextSpan(
              text: 'contact support',
              style: TextStyle(color: primaryColor, decoration: TextDecoration.underline),
              // recognizer: TapGestureRecognizer()..onTap = () { /* contact support */ },
            ),
            const TextSpan(text: '.'),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
