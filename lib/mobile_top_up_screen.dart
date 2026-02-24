import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MobileTopUpScreen extends StatefulWidget {
  const MobileTopUpScreen({super.key});

  @override
  State<MobileTopUpScreen> createState() => _MobileTopUpScreenState();
}

class _MobileTopUpScreenState extends State<MobileTopUpScreen> {
  String _selectedAmount = '\$5.00';
  String _selectedCarrier = 'Cellcard';

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1C2E22);
    const backgroundDark = Color(0xFF102216);

    return Scaffold(
      backgroundColor: surfaceDark,
      appBar: AppBar(
        backgroundColor: surfaceDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text('Mobile Top-Up', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const _PhoneNumberInput(),
                  const SizedBox(height: 24),
                  const _RecentContacts(),
                  const SizedBox(height: 24),
                  _CarrierSelection(selectedCarrier: _selectedCarrier, onCarrierSelected: (carrier) => setState(() => _selectedCarrier = carrier)),
                  const SizedBox(height: 32),
                  _AmountGrid(selectedAmount: _selectedAmount, onAmountSelected: (amount) => setState(() => _selectedAmount = amount)),
                  const SizedBox(height: 32),
                  const _PromoBanner(),
                  const SizedBox(height: 150), // Space for bottom sheet
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: const _BottomAction(),
    );
  }
}

class _PhoneNumberInput extends StatelessWidget {
  const _PhoneNumberInput();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13EC5B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Phone Number', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
        const SizedBox(height: 12),
        TextField(
          controller: TextEditingController(text: '92 883 412'),
          keyboardType: TextInputType.phone,
          style: GoogleFonts.plusJakartaSans(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0x33000000),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 16, top: 18, right: 8),
              child: Text('+855', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            suffixIcon: Container(
              margin: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF1C2E22),
                borderRadius: BorderRadius.circular(12)
              ),
              child: IconButton(
                icon: const Icon(Icons.contacts, color: primaryColor),
                onPressed: () {},
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.check_circle, color: primaryColor, size: 16),
            const SizedBox(width: 4),
            Text('Cellcard detected', style: GoogleFonts.plusJakartaSans(color: primaryColor, fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        )
      ],
    );
  }
}

class _RecentContacts extends StatelessWidget {
  const _RecentContacts();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recent', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
        const SizedBox(height: 12),
        SizedBox(
          height: 80,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _NewContactButton(),
              _RecentContact(name: 'Sophea', imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA31WvsEwyZknY5Ut-XZtWuk_aiaxYYyanv0i0kh2cq-Yl6Il2XTkXjX9UEC3YqB_O7-D67LtABqkLVj90B6hBItfC6lA_hPcLojTIxtRQy7TRXjE1CnvWGtlW2LNofRoiefA13T2sIruO0ENu0kc2In3Kyt_fO8k-cZtTk64pncBUghtot8Vjp2txlIi3LYhPDDWQ-57dZmv2RlJ2LwiEDseJPyV80qn283mUz9_ZQZSwlhE-XMoCqPJKy0TUQC2IELfC7XAh251k'),
              _RecentContact(name: 'Dara', imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBSWX_EC7NKGLQ7JbVvr179BTaDnLKeiI-9mj-ia_AXHRttBx_IKQrF9kCXnwEzrel-yPbhucyCR8qsTrd42vnVrovyevbyzQE3gMNYAzK5IF0KWNuiCCLfQG2H6hAQ_sIgsL0Bvs94FiNUqKA1K2SRYpz7BrLu6Bwn90aXIXzSFRpArF2liamBG1pR0NCiO-GGnHFNchonvxa9dTJ2uqnNbCqeSaqBQRF_NQmxyp39LMU_PXclr9atSbXutA-npOd_8FbuiGLIMak'),
              _RecentContact(name: 'Mom', initial: 'M', color: Colors.pink),
              _RecentContact(name: 'Visal', initial: 'V', color: Colors.teal),
            ],
          ),
        ),
      ],
    );
  }
}

class _NewContactButton extends StatelessWidget {
  const _NewContactButton();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13EC5B);
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey[600]!, style: BorderStyle.solid, width: 2),
            ),
            child: Icon(Icons.add, color: Colors.grey[400], size: 28),
          ),
          const SizedBox(height: 8),
          Text('New', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}

class _RecentContact extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final String? initial;
  final Color? color;

  const _RecentContact({required this.name, this.imageUrl, this.initial, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color?.withOpacity(0.2) ?? Colors.grey[800],
            ),
            child: ClipOval(
              child: imageUrl != null 
                ? Image.network(imageUrl!, fit: BoxFit.cover)
                : Center(child: Text(initial ?? '', style: GoogleFonts.plusJakartaSans(color: color, fontSize: 24, fontWeight: FontWeight.bold))), 
            )
          ),
          const SizedBox(height: 8),
          Text(name, style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}

class _CarrierSelection extends StatelessWidget {
  final String selectedCarrier;
  final Function(String) onCarrierSelected;

  const _CarrierSelection({required this.selectedCarrier, required this.onCarrierSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Carrier', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _CarrierButton(name: 'Cellcard', logo: const Text('C', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)), color: Colors.orange, isSelected: selectedCarrier == 'Cellcard', onTap: () => onCarrierSelected('Cellcard'))),
            const SizedBox(width: 12),
            Expanded(child: _CarrierButton(name: 'Smart', logo: const Text('S', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)), color: Colors.green, isSelected: selectedCarrier == 'Smart', onTap: () => onCarrierSelected('Smart'))),
             const SizedBox(width: 12),
            Expanded(child: _CarrierButton(name: 'Metfone', logo: const Text('M', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)), color: Colors.red, isSelected: selectedCarrier == 'Metfone', onTap: () => onCarrierSelected('Metfone'))),
          ],
        ),
      ],
    );
  }
}

class _CarrierButton extends StatelessWidget {
  final String name;
  final Widget logo;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _CarrierButton({required this.name, required this.logo, required this.color, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13EC5B);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFF1C2E22),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? primaryColor : Colors.grey[800]!, width: 2),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  child: Center(child: logo),
                ),
                const SizedBox(height: 8),
                 Text(name.toUpperCase(), style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
             if(isSelected)
              Positioned(
                top: 8, right: 8,
                child: Container(
                  width: 20, height: 20,
                  decoration: const BoxDecoration(color: primaryColor, shape: BoxShape.circle),
                  child: const Icon(Icons.check, color: Colors.black, size: 14),
                ),
              )
          ],
        ),
      ),
    );
  }
}


class _AmountGrid extends StatelessWidget {
  final String selectedAmount;
  final Function(String) onAmountSelected;
  const _AmountGrid({required this.selectedAmount, required this.onAmountSelected});

  @override
  Widget build(BuildContext context) {
    final amounts = [
      '\$1.00', '\$2.00', '\$5.00',
      '\$10.00', '\$20.00', 'Custom'
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Text('Amount', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 1)),
             Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF1C2E22),
                borderRadius: BorderRadius.circular(8)
              ),
              child: Text('USD', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w600))
             )
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.5),
          itemCount: amounts.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final amount = amounts[index];
            final isSelected = amount == selectedAmount;
            return _AmountButton(amount: amount, isSelected: isSelected, onTap: () => onAmountSelected(amount));
          },
        ),
      ],
    );
  }
}

class _AmountButton extends StatelessWidget {
  final String amount;
  final bool isSelected;
  final VoidCallback onTap;

  const _AmountButton({required this.amount, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13EC5B);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : const Color(0xFF1C2E22),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? primaryColor : Colors.grey[800]!),
        ),
        child: Center(
          child: amount == '\$5.00' 
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(amount, style: GoogleFonts.plusJakartaSans(color: isSelected ? Colors.black : Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Popular', style: GoogleFonts.plusJakartaSans(color: isSelected ? Colors.black.withOpacity(0.7) : Colors.grey[400], fontSize: 10, fontWeight: FontWeight.w600)),
                ], 
              )
            : Text(amount, style: GoogleFonts.plusJakartaSans(color: isSelected ? Colors.black : Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 128,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF007BFF), Color(0xFF00C6FF)]),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('PROMO', style: GoogleFonts.plusJakartaSans(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Text('Get 50% cashback on your first top-up!', style: GoogleFonts.plusJakartaSans(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, height: 1.2)),
          ],
        ),
      )
    );
  }
}

class _BottomAction extends StatelessWidget {
  const _BottomAction();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13EC5B);
    const primaryDarkColor = Color(0xFF0FA842);
    const surfaceDark = Color(0xFF1C2E22);
    
    return Container(
      color: surfaceDark,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Payment', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),
              Text('\$5.00', style: GoogleFonts.plusJakartaSans(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: primaryDarkColor,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              shadowColor: primaryColor.withOpacity(0.3),
              elevation: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 4),
                   padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                  child: const Icon(Icons.arrow_forward, color: Colors.black, size: 24),
                ),
                Text('Top Up Now', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black)),
                const SizedBox(width: 48), // To balance the button
              ],
            ),
          ),
        ],
      ),
    );
  }
}
