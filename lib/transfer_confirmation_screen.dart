import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransferConfirmationScreen extends StatelessWidget {
  const TransferConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColorDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      appBar: AppBar(
        backgroundColor: backgroundColorDark.withOpacity(0.8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Confirm Transfer',
          style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Cancel',
              style: GoogleFonts.manrope(color: Colors.grey[400], fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: const [
              SizedBox(height: 16),
              _SummaryCard(),
              SizedBox(height: 24),
              _TermsText(),
              SizedBox(height: 300), // Space for bottom sheet
            ],
          ),
          const _ConfirmationSheet(),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c242d);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Column(
        children: [
          const _TransferFlowVisual(),
          const _DashedDivider(),
          const _FinancialDetails(),
          const SizedBox(height: 24),
          const _NoteDisplay(),
        ],
      ),
    );
  }
}

class _TransferFlowVisual extends StatelessWidget {
  const _TransferFlowVisual();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _TransferParty(
          direction: 'From',
          name: 'Sokha Chen',
          details: 'Savings •••• 1234',
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDJ1On6Vn_H0AVu-8pB2_Z3-5rLT9ZZjY3div0h79OzjzNDaTN5FCpYheOjTb3BNzqWx5LLaPzxeSrD3yfrMUvF5ooxJMijmKMeg33b75BjfS5zzG1GGEmC-s10ZTwd1OfS7cu_qjAe3pKg4ALpuLjbfqS5zcxI4zE6TCxlHRUBPknCTm_32gJJGJufUBYtJYvyYwKoJFUpOwOX-jHlaTIqJIFiQFPRp20fTljqXk3Q_30qDGfSN8lyCOtr5kJkVFFgLD8-p8Uf9o4',
          bankInitial: 'B',
          bankColor: Colors.blue,
        ),
        SizedBox(height: 24),
        _TransferParty(
          direction: 'To',
          name: 'Visal Bour',
          details: 'Checking •••• 9876',
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ5_10eNi68WBivzKGzvBXMfjvll6VRdfqPg7S-_imt-q1TkXRz7UbeW3XVsjOCAZ0C2YLuPrZzdUCvEtEFs6CDe3eRzBp_5p0NW9POjK9ZLb9r3vSJ-wHVBkqZnx7zPNEfbnS0XwTWrKYGmpJgMsbTCvV4Ultoc_o3X5n7RRwcdoiKrQ5M4Y7F5Tt9pblK5m2jg7cEXQhwjEjoLej98diDnwqXzgXF9fLKkHVl4ln64Qp7-Iaa1tGvNp1bBOw1zOAYxhut5TXd_M',
          bankInitial: 'A',
          bankColor: Colors.red,
        ),
      ],
    );
  }
}

class _TransferParty extends StatelessWidget {
  final String direction;
  final String name;
  final String details;
  final String imageUrl;
  final String bankInitial;
  final Color bankColor;

  const _TransferParty({
    required this.direction,
    required this.name,
    required this.details,
    required this.imageUrl,
    required this.bankInitial,
    required this.bankColor,
  });

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c242d);
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage(imageUrl),
          backgroundColor: Colors.grey[800],
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              direction.toUpperCase(),
              style: GoogleFonts.manrope(
                color: Colors.grey[400],
                fontSize: 10,
                fontWeight: FontWeight.w500,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              name,
              style: GoogleFonts.manrope(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Text(
                  details,
                  style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 8,
                  backgroundColor: bankColor,
                  child: Text(
                    bankInitial,
                    style: GoogleFonts.manrope(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final boxWidth = constraints.constrainWidth();
          const dashWidth = 5.0;
          const dashHeight = 1.0;
          final dashCount = (boxWidth / (2 * dashWidth)).floor();
          return Flex(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            direction: Axis.horizontal,
            children: List.generate(dashCount, (_) {
              return SizedBox(
                width: dashWidth,
                height: dashHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Colors.grey[700]),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

class _FinancialDetails extends StatelessWidget {
  const _FinancialDetails();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Amount', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
            Text('\$150.00', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Transaction Fee', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
            Text('Free', style: GoogleFonts.manrope(color: Colors.green[400], fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
         const Divider(color: Colors.transparent),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total', style: GoogleFonts.manrope(color: Colors.grey[400], fontWeight: FontWeight.bold, fontSize: 16)),
            Text('\$150.00', style: GoogleFonts.manrope(color: primaryColor, fontWeight: FontWeight.w800, fontSize: 24)),
          ],
        ),
      ], 
    );
  }
}

class _NoteDisplay extends StatelessWidget {
  const _NoteDisplay();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[800]?.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.edit_note, color: Colors.grey[400]),
          const SizedBox(width: 12),
          Text(
            'Dinner last night 🍕',
            style: GoogleFonts.manrope(color: Colors.grey[400], fontStyle: FontStyle.italic),
          )
        ],
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  const _TermsText();
  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12),
        children: [
          const TextSpan(text: 'By clicking confirm, you agree to the '),
          TextSpan(
            text: 'Terms of Service',
            style: const TextStyle(color: primaryColor, decoration: TextDecoration.underline),
            // recognizer: TapGestureRecognizer()..onTap = () { /* handle tap */ },
          ),
          const TextSpan(text: '.'),
        ],
      ),
    );
  }
}


class _ConfirmationSheet extends StatelessWidget {
  const _ConfirmationSheet();

  @override
  Widget build(BuildContext context) {
    const sheetColor = Color(0xFF1E2732);
    const primaryColor = Color(0xFF137fec);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: BoxDecoration(
          color: sheetColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: -8,
            )
          ],
          border: Border(top: BorderSide(color: Colors.grey[800]!.withOpacity(0.5)))
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0).copyWith(bottom: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 24),
              const Icon(Icons.face, size: 48, color: primaryColor),
              const SizedBox(height: 16),
              Text(
                'Confirm with Face ID',
                style: GoogleFonts.manrope(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              RichText(
                  text: TextSpan(
                      style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14),
                      children: const <TextSpan>[
                    TextSpan(text: 'Payment of '),
                    TextSpan(text: '\$150.00', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    TextSpan(text: ' to Visal Bour'),
                  ])),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                label: Text(
                  'Confirm Transfer',
                  style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                 icon: const Icon(Icons.arrow_forward, color: Colors.white),

              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Use Numeric PIN instead',
                  style: TextStyle(color: primaryColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
