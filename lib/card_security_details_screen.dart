import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardSecurityDetailsScreen extends StatelessWidget {
  const CardSecurityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark.withAlpha(204),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text('Card Details', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: const [SizedBox(width: 48)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const _CardVisual(),
            const SizedBox(height: 32),
            const _RevealButton(),
            const SizedBox(height: 16),
            Text(
              'Authenticate with Face ID to view full card number, CVV, and expiry date.',
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14),
            ),
            const SizedBox(height: 32),
            const _SecondaryActions(),
            const Spacer(),
            const _SecurityNote(),
          ],
        ),
      ),
    );
  }
}

class _CardVisual extends StatelessWidget {
  const _CardVisual();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.586,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: const DecorationImage(
            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuC5Uhr77FOozwXWwXJucwTii5yyns1D2N_OvEUkCBTun2Q5nNhMCJjm0BjTie5wGO5kFW7tAIRu0_FBz0C1y1_IneUSMWppzcZRkhixPgDKtcTVWcrJ01zV_pN-Z1VIQwJ9KEXEp_YclX8QtmKC9LtSoW6A0ZVqJLoc1i7VmA03zU5eycwPusYRx5AUmntrgXw8xf7JQlHA8ajKsmxCf-v32asHpGwil_oobtdjwtJgOac-yj_4SZkZmo2ylpR0pZ6DeBaqnQSlEio'),
            fit: BoxFit.cover,
            opacity: 0.6,
          ),
          gradient: LinearGradient(
            colors: [
              Colors.grey[900]!.withAlpha(230),
              Colors.grey[900]!.withAlpha(102),
              const Color(0xFF137fec).withAlpha(51)
            ],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
          border: Border.all(color: Colors.grey[800]!.withAlpha(128)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('GenZ Bank', style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text('PLATINUM DEBIT', style: GoogleFonts.manrope(fontSize: 10, color: Colors.white.withAlpha(153), letterSpacing: 1.5)),
                    ],
                  ),
                  Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuABDDoUKSLs-xNQ_lWu7uQ7aWpuppFqKzvI53Z2rNbxJNt8X_jwuW78bfDRPFe_v0lJRduFxTTN1jtKlcIbhuzxbBP-OhJpb9n6txa3lLYnFyX5OZu38vCRfjKLJit3B3-2E5Nwcco-CePWvA92xIYc2SK3wmuJ0NFDRlNb_feQW7LplztMKlYOYVhyyvuQgU9JVpLby_h7UuBuVX9hKYbNlPLapbrBI-S_BTZqDAYDFM5Bbk1dVCSmDGvRM9fTj6mo7_RtZBJQUNc',
                    height: 32, color: Colors.white, 
                  ),
                ],
              ),
              Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDTdfB_60UTB7E8j-j_HCmfLISlUOyIN-iw05Q_tMEePJXKgrL9wAeqvDdYmr0CQHig5-92_2B428j97hfc36Io0tH6oEYcua4GwB6hs_5qpeWvZ-JAx7eoMfkuUhW3roMkm7fA2DzH_CKfyQIWUTkD3Twrxwig90PcW73872IbCFkHzEvhQJXMxqm5cecucGFQTp4y4SL8-Ew3Y5xa5h4SWyTgt_PzlIAx26dxI43d4O5FfcZ715W-Nkz_ISHDcUK83HIIan7NREs', 
                 height: 40,
                 fit: BoxFit.contain,
                 color: Colors.white.withAlpha(179),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      Text('**** **** **** 1234', style: GoogleFonts.robotoMono(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                      const Icon(Icons.copy, color: Colors.white70, size: 20),
                    ]
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('EXPIRES', style: GoogleFonts.manrope(fontSize: 10, color: Colors.white.withAlpha(153), letterSpacing: 1.5)),
                          Text('**/**', style: GoogleFonts.robotoMono(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(width: 32),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CVV', style: GoogleFonts.manrope(fontSize: 10, color: Colors.white.withAlpha(153), letterSpacing: 1.5)),
                          Text('***', style: GoogleFonts.robotoMono(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _RevealButton extends StatelessWidget {
  const _RevealButton();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.face, color: Colors.white),
      label: Text('Tap to Reveal Details', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF137fec),
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        shadowColor: const Color(0xFF137fec).withAlpha(102),
        elevation: 10,
      ),
    );
  }
}

class _SecondaryActions extends StatelessWidget {
  const _SecondaryActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _ActionChip(icon: Icons.copy, label: 'Copy Number'),
        _ActionChip(icon: Icons.ac_unit, label: 'Freeze Card'),
        _ActionChip(icon: Icons.settings, label: 'Settings'),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: Colors.grey.withAlpha(26),
          child: Icon(icon, color: Colors.white.withAlpha(179), size: 28),
        ),
        const SizedBox(height: 12),
        Text(label, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _SecurityNote extends StatelessWidget {
  const _SecurityNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.yellow.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.yellow.withAlpha(51)),
      ),
      child: Row(
        children: [
          Icon(Icons.shield, color: Colors.yellow[600], size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.manrope(color: Colors.yellow[600], fontSize: 12),
                children: const [
                  TextSpan(text: 'Security Note: ', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: 'Never share your CVV, PIN, or OTP with anyone. GenZ Bank support will never ask for these details.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
