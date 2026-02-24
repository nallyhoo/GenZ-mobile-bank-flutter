import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FixedDepositScreen extends StatefulWidget {
  const FixedDepositScreen({super.key});

  @override
  State<FixedDepositScreen> createState() => _FixedDepositScreenState();
}

class _FixedDepositScreenState extends State<FixedDepositScreen> {
  String _selectedTenure = '12';
  bool _isAutoRenewal = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: const Color(0xFF101922).withOpacity(0.8),
                pinned: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                title: Text('Fixed Deposit', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
                centerTitle: true,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.help, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const _InterestRateHero(),
                    const _CurrencyToggle(),
                    const _AmountInput(),
                    _TenureSelection(
                      selectedTenure: _selectedTenure,
                      onTenureSelected: (tenure) {
                        setState(() {
                          _selectedTenure = tenure;
                        });
                      },
                    ),
                    const _EarningsProjection(),
                    _AutoRenewalSetting(
                      isAutoRenewal: _isAutoRenewal,
                      onChanged: (value) {
                        setState(() {
                          _isAutoRenewal = value;
                        });
                      },
                    ),
                    const _TermsText(),
                    const SizedBox(height: 100), // For bottom button
                  ],
                ),
              ),
            ],
          ),
          const _ConfirmButton(),
        ],
      ),
    );
  }
}

class _InterestRateHero extends StatelessWidget {
  const _InterestRateHero();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          Text('6.50%', style: GoogleFonts.manrope(fontSize: 60, fontWeight: FontWeight.w800, color: const Color(0xFF137fec))),
          Text('p.a.', style: GoogleFonts.manrope(fontSize: 18, color: const Color(0xFF137fec), fontWeight: FontWeight.w500)),
          const SizedBox(height: 12),
          Text(
            'Maximum yield for 12-month USD deposits. Grow your savings effortlessly.',
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _CurrencyToggle extends StatelessWidget {
  const _CurrencyToggle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF1c252e),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF137fec),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                ),
                child: const Text('USD'),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('KHR', style: GoogleFonts.manrope(color: Colors.grey[400], fontWeight: FontWeight.w500)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmountInput extends StatelessWidget {
  const _AmountInput();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Deposit Amount', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
          const SizedBox(height: 8),
          TextField(
            style: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF1c252e),
              prefixText: '\$ ',
              prefixStyle: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              hintText: '1000.00',
              hintStyle: GoogleFonts.manrope(color: Colors.grey[600], fontSize: 24, fontWeight: FontWeight.bold),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.white.withOpacity(0.1))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.white.withOpacity(0.1))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF137fec), width: 2)),
              suffixIcon: TextButton(
                onPressed: () {},
                child: Text('MAX', style: GoogleFonts.manrope(color: const Color(0xFF137fec), fontWeight: FontWeight.bold)),
              ),
            ),
          ),
           const SizedBox(height: 8),
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Min: \$100.00', style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 12)),
              Text('Balance: \$4,250.80', style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }
}

class _TenureSelection extends StatelessWidget {
  final String selectedTenure;
  final ValueChanged<String> onTenureSelected;

  const _TenureSelection({required this.selectedTenure, required this.onTenureSelected});

  @override
  Widget build(BuildContext context) {
    return Padding(
       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Text('Select Tenure', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
           const SizedBox(height: 12),
           GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _TenureOption(value: '3', isSelected: selectedTenure == '3', onSelected: onTenureSelected),
              _TenureOption(value: '6', isSelected: selectedTenure == '6', onSelected: onTenureSelected),
              _TenureOption(value: '12', isSelected: selectedTenure == '12', onSelected: onTenureSelected, isBest: true),
              _TenureOption(value: '24', isSelected: selectedTenure == '24', onSelected: onTenureSelected),
            ],
           ),
         ],
       ),
    );
  }
}

class _TenureOption extends StatelessWidget {
  final String value;
  final bool isSelected;
  final bool isBest;
  final ValueChanged<String> onSelected;

  const _TenureOption({required this.value, required this.isSelected, required this.onSelected, this.isBest = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(value),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF137fec) : const Color(0xFF1c252e),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isSelected ? const Color(0xFF137fec) : Colors.white.withOpacity(0.1)),
              boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF137fec).withOpacity(0.3), blurRadius: 10)] : [],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(value, style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  Text('Mo', style: GoogleFonts.manrope(fontSize: 12, color: isSelected ? Colors.white.withOpacity(0.9) : Colors.grey[400])),
                ],
              ),
            ),
          ),
          if (isBest)
            Positioned(
              top: -8,
              right: -8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green[500],
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text('BEST', style: GoogleFonts.manrope(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
        ],
      ),
    );
  }
}

class _EarningsProjection extends StatelessWidget {
  const _EarningsProjection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1c252e),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your Projected Earnings', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _EarningRow('Principal Amount', '\$1,000.00'),
            _EarningRow('Interest Rate', '6.50% p.a.', isPrimary: true),
            _EarningRow('Profit Earned', '+\$65.00', isGreen: true),
            const Divider(color: Colors.white12, height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total at Maturity', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
                    Text('Nov 24, 2024', style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 10)),
                  ],
                ),
                Text('\$1,065.00', style: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

Widget _EarningRow(String title, String value, {bool isPrimary = false, bool isGreen = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
        Text(value, style: GoogleFonts.manrope(
          color: isPrimary ? const Color(0xFF137fec) : isGreen ? Colors.green[400] : Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        )),
      ],
    ),
  );
}

class _AutoRenewalSetting extends StatelessWidget {
  final bool isAutoRenewal;
  final ValueChanged<bool> onChanged;

  const _AutoRenewalSetting({required this.isAutoRenewal, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
         decoration: BoxDecoration(
          color: const Color(0xFF1c252e),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Auto-renewal', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.w500)),
                  Text('Re-invest principal & interest', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
                ],
              ),
            ),
            Switch(
              value: isAutoRenewal,
              onChanged: onChanged,
              activeThumbColor: const Color(0xFF137fec),
            ),
          ],
        ),
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  const _TermsText();
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Text.rich(
        TextSpan(
          style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 10),
          children: [
            const TextSpan(text: 'By opening this account, you agree to our '),
            TextSpan(text: 'General Terms & Conditions', style: TextStyle(color: const Color(0xFF137fec), decoration: TextDecoration.underline)),
            const TextSpan(text: ' and '),
            TextSpan(text: 'Fixed Deposit Rules', style: TextStyle(color: const Color(0xFF137fec), decoration: TextDecoration.underline)),
            const TextSpan(text: '. Rates are subject to change.'),
          ]
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ConfirmButton extends StatelessWidget {
  const _ConfirmButton();
  
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF101922).withOpacity(0.9),
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1)))
        ),
        child: ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
            backgroundColor: const Color(0xFF137fec),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            shadowColor: const Color(0xFF137fec).withOpacity(0.4),
            elevation: 10,
          ),
          label: Text('Open Account Now', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, fontSize: 16)),
          icon: const Icon(Icons.arrow_forward),
        ),
      ),
    );
  }
}
