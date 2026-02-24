import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderPhysicalCardScreen extends StatelessWidget {
  const OrderPhysicalCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark.withOpacity(0.9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text(
          'Order Physical Card',
          style: GoogleFonts.manrope(
              fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 120), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _CardPreview(),
                const SizedBox(height: 24),
                const _ColorSelection(),
                const Divider(color: Colors.white12, height: 64),
                const _DeliveryAddress(),
                const Divider(color: Colors.white12, height: 64),
                const _OrderSummary(),
              ],
            ),
          ),
          const _ConfirmButtonFooter(),
        ],
      ),
    );
  }
}

class _CardPreview extends StatelessWidget {
  const _CardPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      width: double.infinity,
      height: 220, 
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF137fec).withOpacity(0.25),
            blurRadius: 50,
            offset: const Offset(0, 20),
          )
        ],
        image: const DecorationImage(
          image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuDkwZ_EM9geblS8GoX7ds4TEWHUD3JmMHYpGvcOSJ4s2KWB-IZpoOH2KPo6u_l93Pbw-VjRY8op8HgIlc_RkNguWjgpyKbdUsFXn77FEzEilVGGRkenlumNA-O4KHTjQGL7XF-D7DzL_SYcPEZuUV-8iOhIjAC9uj0iFmKOe7Nbnw26arxhoOFLEt24RhhaDljKXgrL9n_R2qB9n8rmAx3X5dINPmK0Hbt6p_NYCwAuK5DdV0ChuszPzQZIgmVqU8gnnCRElwrS2bU'),
          fit: BoxFit.cover,
          opacity: 0.8,
          blendMode: BlendMode.overlay,
        ),
        gradient: const LinearGradient(
          colors: [Color(0xFF1f2937), Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.contactless, color: Colors.white.withOpacity(0.8), size: 32),
                Text(
                  'GENZ',
                  style: GoogleFonts.manrope(
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      letterSpacing: 2,
                      fontSize: 18),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '•••• •••• •••• 4291',
                  style: GoogleFonts.sourceCodePro(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Text('CARD HOLDER', style: GoogleFonts.manrope(fontSize: 10, color: Colors.white.withOpacity(0.6), letterSpacing: 1.5)),
                            Text('SOKHA CHAN', style: GoogleFonts.manrope(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                        ]
                    ),
                    Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuAguJ9cgqeyi6ZmDlo7S0b2pORv33PoLYivMj8DG7SVnDWJGeLEOpPO5pM34oi_cyqZizApe9pSqOkxyd9uNC2rhYaCCb9iSIzQdBxow5iPutbZ9pPJVhGlWO0e4ifIlpcXFfLCG5w4vD0Zef-zdzrkz7J4RZa0GGXJUVBBpcsAIP8bEcfXPk9ccYTgk6_htF-MTvvOWepb8-Gq-tt7Ac9RUlazPLYpYyJDF_RlHQ7xtNPOfns0c1mvblwpG9ZZg3jVWSCRJaqmvAo', height: 32, opacity: const AlwaysStoppedAnimation(0.9)),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}


class _ColorSelection extends StatefulWidget {
  const _ColorSelection();

  @override
  State<_ColorSelection> createState() => _ColorSelectionState();
}

class _ColorSelectionState extends State<_ColorSelection> {
    int _selectedIndex = 0;
    final List<Map<String, dynamic>> colors = [
        {'color': const Color(0xFF111111), 'name': 'Midnight', 'iconColor': Colors.white},
        {'color': Colors.blue.shade600, 'name': 'Electric', 'iconColor': Colors.white},
        {'color': Colors.pink.shade500, 'name': 'Hot Pink', 'iconColor': Colors.white},
        {'color': Colors.green.shade400, 'name': 'Cyber', 'iconColor': Colors.black},
    ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose your vibe',
          style: GoogleFonts.manrope(
              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: colors.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
                final item = colors[index];
                final isSelected = _selectedIndex == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: item['color'],
                        shape: BoxShape.circle,
                        border: isSelected ? Border.all(color: const Color(0xFF137fec), width: 2) : null,
                        boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF137fec).withOpacity(0.3), blurRadius: 8)] : [],
                      ),
                      child: isSelected ? Icon(Icons.check, color: item['iconColor']) : null,
                    ),
                    const SizedBox(height: 8),
                     AnimatedOpacity(
                         duration: const Duration(milliseconds: 200),
                         opacity: isSelected ? 1.0 : 0.0,
                         child: Text(
                             item['name'],
                             style: GoogleFonts.manrope(fontSize: 12, color: Colors.grey[400], fontWeight: FontWeight.w500),
                         ),
                     ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _DeliveryAddress extends StatelessWidget {
  const _DeliveryAddress();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
                 Text('Where\'s the drop?', style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                 Text('Edit', style: GoogleFonts.manrope(fontSize: 14, color: const Color(0xFF137fec), fontWeight: FontWeight.bold)),
             ]
         ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1c2127),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[800]!),
          ),
          child: Column(
            children: [
              Container(
                height: 128,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                      image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCPuUUyJy9PmnliG2XJp6t9nDXooCC7OU7mRmghMS_EbZ_sa3-Wclqrgxy5E-iqeH49NeCdGMz6hf-vwbhsK5_pWFKrzKSUJcbxpYAYdBi1HyiB5K4Ch5Oi7zDwgNjxJQGUDEKpNs4-H23FvpqzugXxeAgfaITGOwvWs5zOl-ZMpdvMdAcRwf88wYjV-kAqr2GFi0QxXoYiKAra9SI-BoOIHZH1yKKjXbcLLZhzU4tRTw_QamqnzgIwq5rIIlWeXwoSTd9s0Z47yoY'),
                      fit: BoxFit.cover,
                      opacity: 0.8
                  ),
                ),
                child: Center(
                  child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: Color(0xFF137fec),
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Color(0xFF137fec), blurRadius: 10)]
                      ),
                      child: const Icon(Icons.location_on, color: Colors.white)
                  ),
                ),
              ),
              const SizedBox(height: 12),
               Row(
                  children: [
                      const Icon(Icons.home_pin, color: Color(0xFF137fec)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                  Text('BKK1, Phnom Penh', style: GoogleFonts.manrope(color: Colors.white, fontWeight: FontWeight.bold)),
                                  TextField(
                                      style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 14),
                                      decoration: InputDecoration(
                                          hintText: 'Apartment, Suite, Unit, etc.',
                                          hintStyle: GoogleFonts.manrope(color: Colors.grey[600]),
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: const EdgeInsets.symmetric(vertical: 4),
                                      ),
                                  )
                              ]
                          )
                      ),
                  ]
              )
            ],
          ),
        ),
      ],
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('The Breakdown', style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1c2127),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              _buildSummaryRow('Card Issuance Fee', '\$5.00'),
              const SizedBox(height: 12),
              _buildSummaryRow('Standard Delivery', 'Free', isFree: true),
              const Divider(color: Colors.white12, height: 24),
              _buildSummaryRow('Total', '\$5.00', isTotal: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isFree = false, bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.manrope(color: isTotal ? Colors.white : Colors.grey[400], fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 16 : 14)),
        Text(value, style: GoogleFonts.manrope(color: isTotal ? const Color(0xFF137fec) : (isFree ? Colors.green : Colors.white), fontWeight: FontWeight.bold, fontSize: isTotal ? 20 : 14)),
      ],
    );
  }
}

class _ConfirmButtonFooter extends StatelessWidget {
  const _ConfirmButtonFooter();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        decoration: BoxDecoration(
          color: const Color(0xFF111418),
          border: Border(top: BorderSide(color: Colors.grey[800]!)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF137fec),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                shadowColor: const Color(0xFF137fec).withOpacity(0.4),
                elevation: 8,
              ),
              child: Text(
                'Confirm Order — \$5.00',
                style: GoogleFonts.manrope(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Fee will be deducted from your main account immediately.',
              style: GoogleFonts.manrope(color: Colors.grey[500], fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
