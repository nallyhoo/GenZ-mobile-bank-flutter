import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyKhQrCodeScreen extends StatelessWidget {
  const MyKhQrCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text('Receive Money', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            _SegmentedControl(),
            SizedBox(height: 24),
            _QrCodeCard(),
            SizedBox(height: 32),
            _SetAmountButton(),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomActions(),
    );
  }
}

class _SegmentedControl extends StatelessWidget {
  const _SegmentedControl();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1c242d),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF137fec),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: Text('My QR', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {},
              child: Text('Scan QR', style: GoogleFonts.manrope(color: Colors.grey[400])),
            ),
          ),
        ],
      ),
    );
  }
}

class _QrCodeCard extends StatelessWidget {
  const _QrCodeCard();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c232d);
    const primaryColor = Color(0xFF137fec);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[800]!),
        boxShadow: const [
          BoxShadow(color: Color.fromRGBO(19, 127, 236, 0.4), blurRadius: 25, spreadRadius: -10)
        ]
      ),
      child: Column(
        children: [
          const _KhqrHeader(),
          const SizedBox(height: 24),
          const _QrCodeImage(),
          const SizedBox(height: 24),
          const _UserInfo(),
           const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: surfaceDark, width: 2)
            ),
            child: Text('KHR (៛)', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          )
        ],
      ),
    );
  }
}


class _KhqrHeader extends StatelessWidget {
  const _KhqrHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.red.shade600,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(child: Text('KHQR', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: -0.5), textAlign: TextAlign.center,)),
            ),
            const SizedBox(width: 8),
            const VerticalDivider(width: 20, color: Colors.grey, thickness: 1),
             Text('CAMBODIA', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12, letterSpacing: 1)),
          ], 
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF137fec).withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Text('KHQR Standard', style: TextStyle(color: Color(0xFF137fec), fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

class _QrCodeImage extends StatelessWidget {
  const _QrCodeImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF137fec), Color(0xFFa855f7)]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuB7qP56Pc4O75GmIF-C6K6COj7hFrAb6oRT7A5ylThiW58uyd2uzlR35jO7Cy5dtPMv1vL2qK8tDp_KQ--jkzZMKDyt96poG95c5uhTLn2foasUo7Cyg34__25qeFXGUW64zYWd_N6Ywyze8Ig8033ektVe6iyzSuyZrgs7V9S8nxjBwaztfnQvu_MmBSQOInDGsJmmzQI3e4qvXhLUvKyJJu5WCdmvs8c3UzlhXtc6ZJl_YizHF6vF-F-J9_clEh_3UIcn16EaXVM',
              width: 224,
              height: 224,
              fit: BoxFit.contain,
            ),
             Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5)]
              ),
              child: const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFF137fec),
                child: Icon(Icons.account_balance_wallet, color: Colors.white, size: 18),
              ),
            )
          ], 
        ),
      ),
    );
  }
}


class _UserInfo extends StatelessWidget {
  const _UserInfo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Sophea Chan', style: GoogleFonts.manrope(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 4),
        Text('Acleda Bank Plc.', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
        const SizedBox(height: 12),
        const Divider(color: Colors.grey, height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('012 *** 789', style: GoogleFonts.manrope(color: Colors.grey[300], fontSize: 16, letterSpacing: 1)),
            const SizedBox(width: 8),
            const Icon(Icons.copy, color: Color(0xFF137fec), size: 18),
          ],
        )
      ],
    );
  }
}

class _SetAmountButton extends StatelessWidget {
  const _SetAmountButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Text('Set Amount (Optional)', style: GoogleFonts.manrope(color: Colors.grey[400], fontWeight: FontWeight.w500)),
      label: const Icon(Icons.add_circle_outline, color: Colors.grey, size: 20),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        side: BorderSide(color: Colors.grey[700]!, style: BorderStyle.solid, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _BottomActions extends StatelessWidget {
  const _BottomActions();

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);
    const primaryColor = Color(0xFF137fec);

    return Container(
      color: backgroundDark.withOpacity(0.8),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download, color: Colors.white),
                  label: Text('Save Image', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: Text('Share Link', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ 
              Icon(Icons.history, color: Colors.grey[600], size: 16),
              const SizedBox(width: 8),
              Text('Last received: 5,000 KHR from Dara', style: GoogleFonts.manrope(color: Colors.grey[600], fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }
}
