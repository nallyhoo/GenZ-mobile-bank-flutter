import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransferSuccessScreen extends StatefulWidget {
  const TransferSuccessScreen({super.key});

  @override
  State<TransferSuccessScreen> createState() => _TransferSuccessScreenState();
}

class _TransferSuccessScreenState extends State<TransferSuccessScreen> with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 3),
    vsync: this,
  )..repeat(reverse: true);

  late final Animation<Offset> _offsetAnimation = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(0, -0.05),
  ).animate(CurvedAnimation(
    parent: _controller,
    curve: Curves.easeInOut,
  ));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0df246);
    const backgroundDark = Color(0xFF102214);

    return Scaffold(
      backgroundColor: backgroundDark,
      body: Stack(
        children: [
          const _ConfettiBackground(),
          SafeArea(
            child: Column(
              children: [
                 Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('Done', style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      _SuccessVisual(),
                      _StatusMessage(),
                      _ReceiptCard(),
                      _ActionButtons(),
                    ],
                  ),
                ),
                const _SendAgainButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ConfettiBackground extends StatelessWidget {
  const _ConfettiBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [Color(0x0A0DF246), Colors.transparent],
          center: Alignment(0, 0),
          radius: 1,
          stops: [0, 0.5]
        )
      ),
    );
  }
}


class _SuccessVisual extends StatelessWidget {
  const _SuccessVisual();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0df246);
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      width: 128,
      height: 128,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white.withOpacity(0.8),
            primaryColor.withOpacity(0.8),
            primaryColor.withOpacity(0.4),
          ],
          stops: const [0.1, 0.6, 1.0],
          center: const Alignment(-0.5, -0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.4),
            blurRadius: 30,
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: const Icon(
        Icons.check,
        color: Color(0xFF102214),
        size: 64,
      ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  const _StatusMessage();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0df246);
    const textMuted = Color(0xFF9cbaa3);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        children: [
          Text(
            'Money Sent!',
            style: GoogleFonts.manrope(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              style: GoogleFonts.manrope(color: textMuted, fontSize: 16),
              children: const <TextSpan>[
                TextSpan(text: 'You successfully sent '),
                TextSpan(text: '\$25.00', style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
                TextSpan(text: ' to Sothea.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _ReceiptCard extends StatelessWidget {
  const _ReceiptCard();

  @override
  Widget build(BuildContext context) {
    const cardDark = Color(0xFF1a2e20);
    const innerCard = Color(0xFF152319);
    const textMuted = Color(0xFF9cbaa3);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: cardDark,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: innerCard,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                children: [
                  Text('Total Amount', style: GoogleFonts.manrope(color: textMuted, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('\$25.00', style: GoogleFonts.manrope(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            const Divider(color: Colors.white10),
            const SizedBox(height: 16),
            _buildDetailRow('To', 'Sothea Oun', avatar: true),
            _buildDetailRow('Bank', 'ABA Bank', icon: Icons.account_balance),
            _buildDetailRow('Date', 'Oct 24, 2023, 10:42 AM'),
            _buildDetailRow('Ref ID', '#TXN9928371'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {IconData? icon, bool avatar = false}) {
    const textMuted = Color(0xFF9cbaa3);
    const primaryColor = Color(0xFF0df246);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.manrope(color: textMuted, fontSize: 14)),
          Row(
            children: [
              if (avatar)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [primaryColor, Colors.blue]),
                  ),
                ),
              if (icon != null)
                Icon(icon, color: primaryColor, size: 18),
              const SizedBox(width: 8),
              Text(value, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(icon: Icons.share, label: 'Share Receipt'),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildActionButton(icon: Icons.download, label: 'Save Image'),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required IconData icon, required String label}) {
    const primaryColor = Color(0xFF0df246);
    return ElevatedButton.icon(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
      icon: Icon(icon, color: primaryColor),
      label: Text(label, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }
}


class _SendAgainButton extends StatelessWidget {
  const _SendAgainButton();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0df246);
    const backgroundDark = Color(0xFF102214);
    return Container(
        padding: const EdgeInsets.all(16.0),
        width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: backgroundDark,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 20),
          shadowColor: primaryColor.withOpacity(0.5),
          elevation: 10,
        ),
        label: Text('Send Again', style: GoogleFonts.manrope(fontWeight: FontWeight.w800, fontSize: 18)),
        icon: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
