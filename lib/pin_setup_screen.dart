import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PinSetupScreen extends StatefulWidget {
  const PinSetupScreen({super.key});

  @override
  State<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends State<PinSetupScreen> {
  String _pin = '';

  void _onKeyPressed(String value) {
    setState(() {
      if (value == 'backspace') {
        if (_pin.isNotEmpty) {
          _pin = _pin.substring(0, _pin.length - 1);
        }
      } else if (_pin.length < 6) {
        _pin += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const _Title(),
                  const SizedBox(height: 48),
                  _PinDots(pinLength: _pin.length),
                  const SizedBox(height: 24), // For error message
                ],
              ),
            ),
            _NumericKeypad(onKeyPressed: _onKeyPressed),
            const _SecureBadge(),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () {},
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Help',
              style: TextStyle(
                color: Color(0xFF137fec),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Set your 6-digit PIN',
          textAlign: TextAlign.center,
          style: GoogleFonts.manrope(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Secure your account with a code you\'ll remember.',
          textAlign: TextAlign.center,
          style: GoogleFonts.manrope(
            color: Colors.grey[400],
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

class _PinDots extends StatelessWidget {
  final int pinLength;

  const _PinDots({required this.pinLength});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        final bool isFilled = index < pinLength;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 8),
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isFilled ? const Color(0xFF137fec) : Colors.grey[800],
            boxShadow: isFilled
                ? [
                    BoxShadow(
                      color: const Color(0xFF137fec).withOpacity(0.5),
                      blurRadius: 10,
                    )
                  ]
                : [],
          ),
        );
      }),
    );
  }
}

class _NumericKeypad extends StatelessWidget {
  final ValueSetter<String> onKeyPressed;

  const _NumericKeypad({required this.onKeyPressed});

  @override
  Widget build(BuildContext context) {
    final buttons = [
      '1', '2', '3',
      '4', '5', '6',
      '7', '8', '9',
      '', '0', 'backspace',
    ];

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: buttons.length,
        itemBuilder: (context, index) {
          final item = buttons[index];
          if (item.isEmpty) return const SizedBox.shrink();
          return _KeypadButton(
            label: item,
            onTap: () => onKeyPressed(item),
          );
        },
      ),
    );
  }
}

class _KeypadButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _KeypadButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: Center(
        child: label == 'backspace'
            ? const Icon(
                Icons.backspace,
                color: Colors.white,
                size: 28,
              )
            : Text(
                label,
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}

class _SecureBadge extends StatelessWidget {
  const _SecureBadge();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock, color: Colors.grey[600], size: 16),
          const SizedBox(width: 8),
          Text(
            'Secured by GenZ Banking',
            style: GoogleFonts.manrope(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
