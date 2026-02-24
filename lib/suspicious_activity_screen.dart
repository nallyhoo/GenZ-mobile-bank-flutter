import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SuspiciousActivityScreen extends StatelessWidget {
  const SuspiciousActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF221010),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: const [
                  _AlertIcon(),
                  _Headline(),
                  _FrozenCardIndicator(),
                  _TransactionDetailsCard(),
                ],
              ),
            ),
            const _ActionArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Expanded(
            child: Text(
              'Security Alert',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 48), // To balance the back button
        ],
      ),
    );
  }
}

class _AlertIcon extends StatelessWidget {
  const _AlertIcon();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Center(
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFf20d0d).withOpacity(0.1),
            border: Border.all(color: const Color(0xFFf20d0d), width: 2),
          ),
          child: const Icon(
            Icons.gpp_maybe,
            color: Color(0xFFf20d0d),
            size: 40,
          ),
        ),
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Suspicious Activity\nDetected',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We noticed an unusual transaction on your Virtual Visa Card. For your safety, we have temporarily frozen your card.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.grey[400],
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _FrozenCardIndicator extends StatelessWidget {
  const _FrozenCardIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFf20d0d).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFf20d0d).withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock, color: Color(0xFFf20d0d), size: 20),
          const SizedBox(width: 8),
          Text(
            'CARD FROZEN',
            style: GoogleFonts.inter(
              color: const Color(0xFFf20d0d),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionDetailsCard extends StatelessWidget {
  const _TransactionDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2f1b1b),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          _buildMerchantInfo(),
          const Divider(height: 32, color: Colors.white10),
          _buildTransactionSpecifics(),
          const _MapPreview(),
        ],
      ),
    );
  }

  Widget _buildMerchantInfo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: const DecorationImage(
              image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBhK1GYmLmLYyChFGr-3vs4lLe-pvwARpMU9f_B3eWUhnYzb-dwA8fb_BNZ9jZLkolyaTUOofwlA9dQ6TEmpf4JiJtQ9KH6Qj5u9u3_4IJvVgJJOhOE-P7OftYItJw9nXTaWk6HuoqzjwQX4V_FbmXzi9gWP5qZfJInXb8KJYG8s-76t9G3tsRNIe81FRZBPFsZMJQ3p2pRpc8Exa-YaXHi1psZ8FVdy7expzIGJincDPB4nMCrXE50gHj5Feit6E-RMHeNu4Ylw_s'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Merchant', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
              const Text('Steam Games', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Digital Purchase', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('Amount', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
            const Text('\$49.99', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildTransactionSpecifics() {
    return Column(
      children: [
        _buildDetailRow(Icons.schedule, 'Time', 'Just now'),
        _buildDetailRow(Icons.location_on, 'Location', 'Phnom Penh, KH'),
        _buildDetailRow(Icons.credit_card, 'Card', 'Virtual Visa •••• 4291'),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[400], size: 18),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 14)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _MapPreview extends StatelessWidget {
  const _MapPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 96,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuDuOe4vSF49ru_AkGKFoNn5xXppkrBqF6vdtONvmJG7MKQs4qlc-dieOfS2ELtmItBdlQDBzynDxB4RZUMrPNl1co2esuOg_sOVFAT66KaL6dqaUtX4Hr7bMTeoYX06BqSKafy7syFAtpfoYWKOlYD0MFQSR0eA94FfgrQ3BJo79uen8xbPI8YjjnT1u5YR3pK7kc9pImxPfElpD38Iu4NQGNwrnceJFe_xQ9dgZ2bN5GPWFS7jCuTRj0C1_XkqPgNemShCI_jTLRI'),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      child: Center(
        child: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFf20d0d),
            boxShadow: [BoxShadow(color: const Color(0xFFf20d0d).withOpacity(0.8), blurRadius: 10)],
          ),
        ),
      ),
    );
  }
}

class _ActionArea extends StatelessWidget {
  const _ActionArea();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFf20d0d),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.support_agent),
            label: const Text('Contact Fraud Support', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              side: BorderSide(color: Colors.grey[700]!),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Yes, it was me', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.face, color: Colors.grey[400], size: 16),
              const SizedBox(width: 8),
              Text(
                'Face ID verification required',
                style: TextStyle(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
