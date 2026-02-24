import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class MyCardsScreen extends StatefulWidget {
  const MyCardsScreen({super.key});

  @override
  State<MyCardsScreen> createState() => _MyCardsScreenState();
}

class _MyCardsScreenState extends State<MyCardsScreen> {
  int _selectedCardIndex = 0;

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101F22);
    const primaryColor = Color(0xFF13C8EC);
    const secondaryColor = Color(0xFFDB2777);

    return Scaffold(
      backgroundColor: backgroundDark,
      body: Stack(
        children: [
          const _BackgroundGlow(alignment: Alignment.topLeft, color: primaryColor),
          const _BackgroundGlow(alignment: Alignment.bottomRight, color: secondaryColor),
          SafeArea(
            child: Column(
              children: [
                const _CustomAppBar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _CardsCarousel(onPageChanged: (index) => setState(() => _selectedCardIndex = index)),
                        _PaginationDots(selectedIndex: _selectedCardIndex, itemCount: 2),
                        const SizedBox(height: 24),
                        const _CardStatusToggle(),
                        const SizedBox(height: 32),
                        const _QuickActions(),
                        const SizedBox(height: 32),
                        const _RecentSpendingSheet(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundGlow extends StatelessWidget {
  final Alignment alignment;\n  final Color color;\n
  const _BackgroundGlow({required this.alignment, required this.color});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        height: MediaQuery.of(context).size.height * 0.5,
        decoration: BoxDecoration(
          color: color.withOpacity(0.25),
          shape: BoxShape.circle,
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
          child: Container(color: Colors.transparent),
        ),
      ),
    );
  }
}

class _CustomAppBar extends StatelessWidget {
  const _CustomAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const _GlassIconButton(icon: Icons.arrow_back_ios_new),
          Text('My Cards', style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1)),
          const _GlassIconButton(icon: Icons.add),
        ],
      ),
    );
  }
}

class _CardsCarousel extends StatelessWidget {
  final Function(int) onPageChanged;\n
  const _CardsCarousel({required this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 280, // Card aspect ratio + balance text
          child: PageView(
            onPageChanged: onPageChanged,
            controller: PageController(viewportFraction: 0.85),
            children: const [
              _CardAndBalance(isActive: true),
              _CardAndBalance(isActive: false),
            ],
          ),
        ),
      ],
    );
  }
}

class _CardAndBalance extends StatelessWidget {
  final bool isActive;\n
  const _CardAndBalance({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: isActive ? 1.0 : 0.5,
        child: AnimatedScale(
            duration: const Duration(milliseconds: 300),
            scale: isActive ? 1.0 : 0.95,
            child: Column(
                children: [\n                    isActive ? const _ActiveCard() : const _InactiveCard(),\n                    const SizedBox(height: 24),\n                    if (isActive) const _BalanceDisplay(),\n                ],\n            ),\n        ),\n    );
  }
}


class _ActiveCard extends StatelessWidget {
  const _ActiveCard();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.586,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(colors: [Color(0xFF13C8EC), Color(0xFF0E7490), Color(0xFFBE185D), Color(0xFFDB2777)], begin: Alignment.topLeft, end: Alignment.bottomRight),
           boxShadow: [BoxShadow(color: const Color(0xFF13C8EC).withOpacity(0.3), blurRadius: 20, spreadRadius: -5)]
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CardTopRow(isVirtual: true),
            _CardChip(),
            _CardBottomRow(cardNumber: '•••• 8842', holderName: 'Sokha Chan'),
          ],
        ),
      ),
    );
  }
}

class _InactiveCard extends StatelessWidget {
  const _InactiveCard();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.586,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: const Color(0xFF1C2527),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _CardTopRow(isVirtual: false),
            Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuDTdfB_60UTB7E8j-j_HCmfLISlUOyIN-iw05Q_tMEePJXKgrL9wAeqvDdYmr0CQHig5-92_2B428j97hfc36Io0tH6oEYcua4GwB6hs_5qpeWvZ-JAx7eoMfkuUhW3roMkm7fA2DzH_CKfyQIWUTkD3Twrxwig90PcW73872IbCFkHzEvhQJXMxqm5cecucGFQTp4y4SL8-Ew3Y5xa5h4SWyTgt_PzlIAx26dxI43d4O5FfcZ715W-Nkz_ISHDcUK83HIIan7NREs', height: 40, fit: BoxFit.contain, color: Colors.white.withOpacity(0.7)),
            _CardBottomRow(cardNumber: '•••• 1234', holderName: 'Sokha Chan', isInactive: true),
          ],
        ),
      ),
    );
  }
}


class _CardTopRow extends StatelessWidget {
  final bool isVirtual;\n  const _CardTopRow({required this.isVirtual});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _GlassPanel(\n            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),\n            child: Row(\n                children: [\n                    Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: isVirtual ? Colors.green.shade400 : Colors.orange.shade400)),\n                    const SizedBox(width: 6),\n                    Text(isVirtual ? 'VIRTUAL' : 'PHYSICAL', style: GoogleFonts.manrope(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),\n                ],\n            ),\n        ),
        Icon(Icons.contactless, color: Colors.white.withOpacity(isVirtual ? 0.8 : 0.4), size: 28),
      ],
    );
  }
}

class _CardChip extends StatelessWidget {
    const _CardChip();
    @override
    Widget build(BuildContext context) {
        return Image.network(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDTdfB_60UTB7E8j-j_HCmfLISlUOyIN-iw05Q_tMEePJXKgrL9wAeqvDdYmr0CQHig5-92_2B428j97hfc36Io0tH6oEYcua4GwB6hs_5qpeWvZ-JAx7eoMfkuUhW3roMkm7fA2DzH_CKfyQIWUTkD3Twrxwig90PcW73872IbCFkHzEvhQJXMxqm5cecucGFQTp4y4SL8-Ew3Y5xa5h4SWyTgt_PzlIAx26dxI43d4O5FfcZ715W-Nkz_ISHDcUK83HIIan7NREs', 
            height: 40, 
            fit: BoxFit.contain,
            color: Colors.white,
            colorBlendMode: BlendMode.screen,
        );
    }
}

class _CardBottomRow extends StatelessWidget {
  final String cardNumber;\n  final String holderName;\n  final bool isInactive;\n  const _CardBottomRow({required this.cardNumber, required this.holderName, this.isInactive = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(cardNumber, style: GoogleFonts.sourceCodePro(color: Colors.white.withOpacity(isInactive ? 0.5: 0.7), fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(holderName.toUpperCase(), style: GoogleFonts.manrope(color: Colors.white.withOpacity(isInactive ? 0.8 : 1.0), fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ],
        ),
        isInactive 
            ? Row(children: [Container(width:32, height:32, decoration:BoxDecoration(shape: BoxShape.circle, color: Colors.red.withOpacity(0.8))), Container(width:32, height:32, decoration:BoxDecoration(shape: BoxShape.circle, color: Colors.orange.withOpacity(0.8)))])
            : Text('VISA', style: GoogleFonts.manrope(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic)),
      ],
    );
  }
}


class _BalanceDisplay extends StatelessWidget {
  const _BalanceDisplay();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('TOTAL BALANCE', style: GoogleFonts.manrope(color: const Color(0xFF13C8EC).withOpacity(0.7), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text('\$1,240.50', style: GoogleFonts.manrope(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
      ],
    );
  }
}


class _PaginationDots extends StatelessWidget {
  final int selectedIndex;\n  final int itemCount;\n
  const _PaginationDots({required this.selectedIndex, required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) => AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        width: selectedIndex == index ? 24 : 6,
        height: 6,
        decoration: BoxDecoration(
          color: selectedIndex == index ? const Color(0xFF13C8EC) : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(3),
        ),
      )),
    );
  }
}

class _CardStatusToggle extends StatelessWidget {
  const _CardStatusToggle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: _GlassPanel(
        padding: const EdgeInsets.all(6),
        child: Row(
          children: [
            Expanded(child: _ToggleButton(text: 'Active', icon: Icons.check_circle, isSelected: true)),
            Expanded(child: _ToggleButton(text: 'Freeze', icon: Icons.ac_unit, isSelected: false)),
          ],
        ),
      ),
    );
  }
}

class _ToggleButton extends StatelessWidget {
  final String text;\n  final IconData icon;\n  final bool isSelected;\n
  const _ToggleButton({required this.text, required this.icon, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13C8EC);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? primaryColor.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? Border.all(color: primaryColor.withOpacity(0.3)) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isSelected ? primaryColor : Colors.white.withOpacity(0.4), size: 18),
          const SizedBox(width: 8),
          Text(text, style: GoogleFonts.manrope(color: isSelected ? primaryColor : Colors.white.withOpacity(0.4), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          _ActionChip(icon: Icons.visibility, label: 'Show Details'),
          _ActionChip(icon: Icons.tune, label: 'Limits'),
          _ActionChip(icon: Icons.lock_reset, label: 'Change PIN'),
          _ActionChip(icon: Icons.autorenew, label: 'Replace'),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;\n  final String label;\n
  const _ActionChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF13C8EC);
    return _GlassPanel(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.05)),
            child: Icon(icon, color: Colors.white.withOpacity(0.8)),
          ),
          const SizedBox(height: 12),
          Text(label, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _RecentSpendingSheet extends StatelessWidget {
  const _RecentSpendingSheet();

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(width: 48, height: 4, decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(2))), // Handle
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent Spending', style: GoogleFonts.manrope(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text('View All', style: GoogleFonts.manrope(color: const Color(0xFF13C8EC), fontWeight: FontWeight.bold)),
              ], 
            ),
          ),
          const _TransactionItem(emoji: '🎬', name: 'Netflix Subscription', time: 'Today, 10:42 AM', amount: '-\$12.99'),
          const _TransactionItem(emoji: '☕️', name: 'Brown Coffee', time: 'Yesterday, 8:15 AM', amount: '-\$4.50'),
          const SizedBox(height: 24),
        ], 
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final String emoji;\n  final String name;\n  final String time;\n  final String amount;\n
  const _TransactionItem({required this.emoji, required this.name, required this.time, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: Colors.white.withOpacity(0.05), child: Text(emoji, style: const TextStyle(fontSize: 20))), 
          const SizedBox(width: 12),\n          Expanded(\n            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [\n              Text(name, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.w600)),\n              Text(time, style: GoogleFonts.manrope(color: Colors.white.withOpacity(0.4), fontSize: 12)),\n            ]),\n          ), \n          Text(amount, style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),\n        ],\n      ),\n    );
  }
}

// UTILITY WIDGETS

class _GlassPanel extends StatelessWidget {
  final Widget child;\n  final EdgeInsets? padding;\n  final EdgeInsets? margin;\n  final BorderRadius? borderRadius;\n
  const _GlassPanel({required this.child, this.padding, this.margin, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        child: BackdropFilter(\n            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),\n            child: Container(\n                margin: margin,\n                padding: padding ?? const EdgeInsets.all(4),\n                decoration: BoxDecoration(\n                    color: Colors.white.withOpacity(0.08),\n                    borderRadius: borderRadius ?? BorderRadius.circular(16),\n                    border: Border.all(color: Colors.white.withOpacity(0.1)),\n                ), \n                child: child,\n            ),\n        ),\n    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;\n  const _GlassIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      padding: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(20),
      child: Icon(icon, color: Colors.white, size: 20)
    );
  }
}
