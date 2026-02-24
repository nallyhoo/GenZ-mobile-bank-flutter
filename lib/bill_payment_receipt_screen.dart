import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BillPaymentReceiptScreen extends StatelessWidget {
  const BillPaymentReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);
    const primaryColor = Color(0xFF137fec);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text('Payment Success', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  colors: [primaryColor, Colors.transparent],
                  center: Alignment.topCenter,
                  radius: 0.5,
                  stops: [0, 0.6]
                )
              ),
            )
          ),
          const SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                SizedBox(height: 24),
                _SuccessHeader(),
                SizedBox(height: 32),
                _ReceiptCard(),
                SizedBox(height: 24),
                _ActionButtons(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessHeader extends StatelessWidget {
  const _SuccessHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.green.shade500,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 20, spreadRadius: 5)],
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 48),
        ),
        const SizedBox(height: 16),
        Text('Payment Successful', style: GoogleFonts.manrope(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 4),
        Text('Thank you for your payment!', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
      ],
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  const _ReceiptCard();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    const backgroundDark = Color(0xFF101922);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: surfaceDark,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              const _BillerInfo(),
              const _AmountInfo(),
              const SizedBox(height: 16),
              _buildReceiptDetails(),
            ],
          ),
        ),
        Positioned(top: 130, left: -12, child: Container(width: 24, height: 24, decoration: const BoxDecoration(color: backgroundDark, shape: BoxShape.circle))),
        Positioned(top: 130, right: -12, child: Container(width: 24, height: 24, decoration: const BoxDecoration(color: backgroundDark, shape: BoxShape.circle))),
      ],
    );
  }

  Widget _buildReceiptDetails() {
    return Column(
      children: [
        const Divider(color: Colors.grey, height: 32),
        _buildDetailRow('Consumer Number', '123456789'),
        _buildDetailRow('Date & Time', 'Oct 24, 2023 • 10:30 AM'),
        _buildDetailRow('Transaction ID', 'TRX-88291039', hasCopy: true),
        _buildDetailRow('Payment Method', 'Main Account (**4582)'),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool hasCopy = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
          Row(
            children: [
              Text(value, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14)),
              if (hasCopy)
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Icon(Icons.copy, color: Color(0xFF137fec), size: 16),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BillerInfo extends StatelessWidget {
  const _BillerInfo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Colors.yellow, Colors.orange]),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.electric_bolt, color: Colors.white, size: 32),
        ),
        const SizedBox(height: 8),
        Text('EDC (Electricite du Cambodge)', style: GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 4),
        Text('Bill Payment', style: GoogleFonts.manrope(color: Colors.grey[400])),
      ],
    );
  }
}

class _AmountInfo extends StatelessWidget {
  const _AmountInfo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        children: [
          Text('៛ 168,000', style: GoogleFonts.manrope(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
          Text('(\$42.00)', style: GoogleFonts.manrope(color: Colors.grey[400])),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    const primaryColor = Color(0xFF137fec);

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildActionButton(icon: Icons.download, label: 'Download', surfaceColor: surfaceDark)),
            const SizedBox(width: 16),
            Expanded(child: _buildActionButton(icon: Icons.share, label: 'Share', surfaceColor: surfaceDark)),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            shadowColor: primaryColor.withOpacity(0.3),
            elevation: 10
          ),
          child: Text('Done', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
        ),
      ],
    );
  }

  Widget _buildActionButton({required IconData icon, required String label, required Color surfaceColor}) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
      label: Text(label, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
      style: OutlinedButton.styleFrom(
        backgroundColor: surfaceColor,
        padding: const EdgeInsets.symmetric(vertical: 16),
        side: BorderSide(color: Colors.grey[800]!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
