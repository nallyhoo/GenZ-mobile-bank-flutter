import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BillPaymentEnterDetailsScreen extends StatefulWidget {
  const BillPaymentEnterDetailsScreen({super.key});

  @override
  State<BillPaymentEnterDetailsScreen> createState() => _BillPaymentEnterDetailsScreenState();
}

class _BillPaymentEnterDetailsScreenState extends State<BillPaymentEnterDetailsScreen> {
  bool _isScheduled = false;
  String _selectedCurrency = 'USD';

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {Navigator.of(context).pop();},
        ),
        title: Text('Bill Payment', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    const _BillerHeader(),
                    const SizedBox(height: 24),
                    _buildForm(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
       bottomSheet: const _BottomActions(),
    );
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Consumer Number
        Text('Consumer Number', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
        const SizedBox(height: 8),
        const _ConsumerNumberInput(),
        const SizedBox(height: 24),

        // Amount
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Amount', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
            _CurrencySwitcher(
              selectedCurrency: _selectedCurrency,
              onChanged: (currency) {
                setState(() {
                  _selectedCurrency = currency;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        _AmountInput(currencySymbol: _selectedCurrency == 'USD' ? '\$' : '៛'),
        const SizedBox(height: 16),
        const _AmountSuggestions(),
        const SizedBox(height: 24),

        // Schedule
        _SchedulePayment(
          isScheduled: _isScheduled,
          onChanged: (value) {
            setState(() {
              _isScheduled = value;
            });
          },
        ),
        const SizedBox(height: 150), // To make space for bottom sheet
      ],
    );
  }
}

class _BillerHeader extends StatelessWidget {
  const _BillerHeader();

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[800]!),
        gradient: const LinearGradient(
          colors: [Color(0x0DFFFF00), Colors.transparent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter
        )
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFACC15), Color(0xFFF97316)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [BoxShadow(color: Color(0x33F97316), blurRadius: 20)],
            ),
            child: const Icon(Icons.electric_bolt, color: Colors.white, size: 40),
          ),
          const SizedBox(height: 12),
          Text('Electricity of Cambodia', style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text('EDC', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14)),
        ],
      ),
    );
  }
}

class _ConsumerNumberInput extends StatelessWidget {
  const _ConsumerNumberInput();
  @override
  Widget build(BuildContext context) {
    const surfaceInput = Color(0xFF24303f);
    const primaryColor = Color(0xFF137fec);

    return TextField(
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        hintText: 'Enter 9-digit ID',
        hintStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: const Icon(Icons.tag, color: Colors.grey),
        suffixIcon: TextButton(
          onPressed: () {},
          child: const Text('Scan', style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
        ),
        filled: true,
        fillColor: surfaceInput,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
         focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
      ),
    );
  }
}

class _CurrencySwitcher extends StatelessWidget {
  final String selectedCurrency;
  final ValueChanged<String> onChanged;

  const _CurrencySwitcher({required this.selectedCurrency, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: Row(
        children: [
          _CurrencyButton(
            label: 'USD',
            isSelected: selectedCurrency == 'USD',
            onTap: () => onChanged('USD'),
          ),
          _CurrencyButton(
            label: 'KHR',
            isSelected: selectedCurrency == 'KHR',
            onTap: () => onChanged('KHR'),
          ),
        ],
      ),
    );
  }
}

class _CurrencyButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CurrencyButton({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: GoogleFonts.manrope(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.grey[400],
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _AmountInput extends StatelessWidget {
  final String currencySymbol;
  const _AmountInput({required this.currencySymbol});

  @override
  Widget build(BuildContext context) {
    const surfaceInput = Color(0xFF24303f);
    const primaryColor = Color(0xFF137fec);

    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        hintText: '0.00',
        hintStyle: TextStyle(color: Colors.grey[500]),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16.0, top: 14.0, right: 8.0),
          child: Text(currencySymbol, style: TextStyle(color: Colors.grey[500], fontSize: 20, fontWeight: FontWeight.bold)),
        ),
        filled: true,
        fillColor: surfaceInput,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
         focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
      ),
    );
  }
}

class _AmountSuggestions extends StatelessWidget {
  const _AmountSuggestions();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          _SuggestionChip(amount: '\$10.00'),
          _SuggestionChip(amount: '\$20.00'),
          _SuggestionChip(amount: '\$50.00'),
        ],
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  final String amount;
  const _SuggestionChip({required this.amount});

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);
    
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: surfaceDark,
          side: BorderSide(color: Colors.grey[700]!),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          foregroundColor: Colors.white,
        ),
        child: Text(amount),
      ),
    );
  }
}

class _SchedulePayment extends StatelessWidget {
  final bool isScheduled;
  final ValueChanged<bool> onChanged;

  const _SchedulePayment({required this.isScheduled, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const surfaceDark = Color(0xFF1c2632);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.calendar_today, color: Colors.grey[400], size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Schedule for later', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white)),
                Text('Pay on a specific date', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: isScheduled,
            onChanged: onChanged,
            activeThumbColor: const Color(0xFF137fec),
            trackColor: WidgetStateProperty.all(Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}

class _BottomActions extends StatefulWidget {
  const _BottomActions();

  @override
  State<_BottomActions> createState() => _BottomActionsState();
}

class _BottomActionsState extends State<_BottomActions> {
    bool _saveToFavorites = false;

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);
    const primaryColor = Color(0xFF137fec);

    return Container(
      color: backgroundDark.withOpacity(0.9),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => setState(() => _saveToFavorites = !_saveToFavorites),
            child: Row(
              children: [
                Checkbox(
                  value: _saveToFavorites,
                  onChanged: (value) {
                    setState(() {
                      _saveToFavorites = value ?? false;
                    });
                  },
                  checkColor: Colors.white,
                  activeColor: primaryColor,
                  side: BorderSide(color: Colors.grey[500]!),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
                Text('Save to Favorites', style: GoogleFonts.manrope(color: Colors.grey[300])),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              shadowColor: primaryColor.withOpacity(0.3),
              elevation: 10
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Continue', style: GoogleFonts.manrope(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
