import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PromotionsScreen extends StatelessWidget {
  const PromotionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101922).withOpacity(0.9),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Promotions', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, color: Colors.white)),
            Text('Rewards & Offers for You ✨', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: Colors.grey[400])),
          ],
        ),
        actions: [
          IconButton(onPressed: (){}, icon: const Icon(Icons.search, color: Colors.white,))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _CategoryPills(),
            const SizedBox(height: 16),
            const _TrendingNow(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('For You ✨', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            const SizedBox(height: 16),
            const _PromotionsList(),
          ],
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _CategoryPills extends StatelessWidget {
  const _CategoryPills();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          _Pill(label: 'All', isSelected: true),
          _Pill(label: 'Food 🍔'),
          _Pill(label: 'Travel ✈️'),
          _Pill(label: 'Tech 📱'),
          _Pill(label: 'Fashion 👗'),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;\\n  final bool isSelected;\\n
  const _Pill({required this.label, this.isSelected = false});

  @override\n  Widget @override
  build(BuildContext context) {
    return Padding(\n      padding: const EdgeInsets.only(right: 8.0),\n      child: ActionChip(\n        label: Text(label),\n        labelStyle: GoogleFonts.plusJakartaSans(color: isSelected ? Colors.white : Colors.grey[300], fontWeight: FontWeight.bold, fontSize: 14),        
        backgroundColor: isSelected ? const Color(0xFF137fec) : const Color(0xFF1c2632),
        onPressed: (){},       
      ),      
    );    
  }
}

class _TrendingNow extends StatelessWidget {
  const _TrendingNow();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [\n         Padding(\n          padding: const EdgeInsets.symmetric(horizontal: 16.0),\n          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [\n              Text('Trending Now 🔥', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('See All', style: GoogleFonts.plusJakartaSans(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 12)),\n            ],\n          ),          
        ),\
        const SizedBox(height: 16),\
        SizedBox(\n          height: 180,          
          child: ListView(\n            scrollDirection: Axis.horizontal,            
            padding: const EdgeInsets.only(left: 16),            
            children: const [              
              _TrendingCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuATBAs0NmitGpRX-xsqvJlxSk9TzLsDbrqyaRpZDZ3bQkSPb3HTnPv8J2ULN1o10EZi0jZeCinN0F4RzlQYGanfH28d4kgAR0wNWSSY0AA-_SDRz2JpkDCRD15OdWC3Mg9wmup8fOZCv6NeKbP5OfmXzlgY97WUq48-pET23s6I4yGda0noPkVvzN3J1FMUuVzP-uL-OagB34lLWWgOFAACma21_30xTEQKWBMCNB8x4jjDeUE-lKeGt71pnT9jgZqlR9L3C2S7470', tag: 'Cash Back', title: 'Get \$5 Cashback', subtitle: 'On your first payment at Aeon Mall', icon: Icons.local_mall, tagColor: Color(0xFF4ade80)),
              SizedBox(width: 16),              
              _TrendingCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuASI763V2Nbx2KwUPxBmBWNn4bEPBlS5rexhUP1VCWgs2Zetemn4zJllQHi4nk_xJrPODM5mEXG0vWsWq2gGJGUJkXBv_-tLUKnUgHSAvddSGtcpWfosiJzcbmQp4WeC-Xm_3ggBlvRhjQi7VpSlsQSehjWXKsrQrnbEaEbI1FOjbXMnxvma-0Kjhl33H50dgNZIjVhMU9Oumx2ipWloKHLOdgNb1NrmlA38-V8J9llfETEI5jdA9M7VGrvR2tI3W3zuMNy2ATEnds', tag: 'Limited Time', title: 'Buy 1 Get 1 Free', subtitle: 'Starbucks Cambodia - All Frappuccinos', icon: Icons.coffee, tagColor: Colors.red),              
              SizedBox(width: 16),              
              _TrendingCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAzMm0_oRYGvzxqrhWkukx4gV87JWYwKk91CgmISzCtckM9WsEA5DMXPLEcLeS2iuMhuuOBCAEgugJEIcb2ouC5buo8cQaC0dhsRcdc8VPoJszgOzZMAu2roPs2Uqqfm9nIoMTCNm95UBvhddfWyZ4jeYyRGVd5qe2IpkPcWJzlU47eqMIEjyOoKeSwjV_5k5imxMfwq83zbg6pKOCYRtK730cucCVmAx-1kikxFjpMFTjlv65Gxnz65n7QE57HVdCt1WG90yfHUJg', tag: '50% OFF', title: 'Smart Home Sale', subtitle: 'Upgrade your space with Xiaomi', icon: Icons.devices, tagColor: Colors.yellow),              
            ],            
          ),          
        ),        
      ],      
    );    
  }
}

class _TrendingCard extends StatelessWidget {
  final String imageUrl;\\n  final String tag;\\n  final String title;\\n  final String subtitle;\\n  final IconData icon;\\n  final Color tagColor;\\n\n  const _TrendingCard({required this.imageUrl, required this.tag, required this.title, required this.subtitle, required this.icon, required this.tagColor});\n\n  @override\n  Widget @override
  build(BuildContext context) {\n    return AspectRatio(\n      aspectRatio: 16 / 9,\n      child: Container(\n        width: 288,        
        decoration: BoxDecoration(\n          borderRadius: BorderRadius.circular(16),          
          image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),          
        ),        
        child: Stack(\n          children: [            
            Container(\n              decoration: BoxDecoration(\n                borderRadius: BorderRadius.circular(16),                
                gradient: LinearGradient(colors: [Colors.black.withOpacity(0.9), Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.topCenter),                
              ),              
            ),            
            Positioned(top: 12, right: 12, child: CircleAvatar(backgroundColor: Colors.white.withOpacity(0.1), child: Icon(icon, color: Colors.white, size: 20))),            
            Positioned(\n              bottom: 12,              
              left: 12,              
              child: Column(                
                crossAxisAlignment: CrossAxisAlignment.start,                
                children: [                  
                  Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(4)), child: Text(tag, style: GoogleFonts.plusJakartaSans(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10))),                  
                  const SizedBox(height: 8),                  
                  Text(title, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),                  
                  Text(subtitle, style: GoogleFonts.plusJakartaSans(color: Colors.grey[300], fontSize: 12)),                  
                ],                
              ),              
            )            
          ],          
        ),        
      ),      
    );    
  }
}

class _PromotionsList extends StatelessWidget {
  const _PromotionsList();

  @override\n  Widget @override
  build(BuildContext context) {\n    return Padding(\n      padding: const EdgeInsets.symmetric(horizontal: 16.0),      
      child: Column(\n        children: [          
          _PromotionCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD1Ol6W18MbRz0Wd0azx_3raJuDUQi2rWk3G7A0ZCqD_OERO_NUbz_rVVmuaIj1Q9MXhAH5rLEWCsPkTU03BiFJS8aXvwuXQak7sra8bcReDNURJR5T1oP_r__5gou6LE9DwLZCYeBMvwT0DH4oG32nA5UFf2-iRj40Ug3Lr5y4cGwqYlD8dW3fkuR9lXdoVleM4hdAcjJ3Qx-QQhVyV0ykQeBHVmdb0HDU-hjhLrZAt8xQK7jvWms6_Fy75jin_0x1NP6D7soGYzg', category: 'Travel', title: 'Escape to Koh Rong', subtitle: 'Booking.com • Valid until Dec 31', deal: '20% OFF', logoUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAbFR1YduT_2dDVXwYprlj8IKTvkYTH2ZfozuMMjmGAmRlMgHlu1DMf6fZ0Ti0Taxi4loYgvpe4gUWSqLReOuNNgwPckpqxSTQ_Yu156-KjbwnI30Gs7T0NG5eCYG5siXaNCvv04QQeWnYAlqz274pl8l5u-JVXjx0kNnHqRJIHU8IpncsBJK3xSYBz5uCOxMcLJl-kxd0tEQs2zk5V4Al58_TEXPWxgxGIwNBSXejQx8NpHzQLXaYz7gDctbuZDBJX3Eyn3SZ_4BU'),
          const SizedBox(height: 16),          
          _PromotionCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDQvXsg4t_dr_cIgPOEprNz5lI4tFI4rmYagj5lQZUxjbQ9cs65EXiACP7g8OsWMVlIVcV6FQRmbh7snq4g6Nbo_bseq0GsBJ8k-PAm5YX6bsUfeVM4c8eqL29BpR-VEb6KkrUV1ftxpeK360CbRTKiO9TJPsLvTJ9-rps-2HPdXlGWvD0HBrgEmZ6TIUYn2T0fhn8lTl_YMxupCcKxIyduEDVRrjsO4cUvuPV_RijdXV0eFJ_JwqIfbjfGYjuKtWtVx8u2Pj0TZGw', category: 'Food', title: 'Family Feast Bundle', subtitle: 'Burger King • Weekends Only', deal: 'Combo Deal', logoUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDD8sOXTjczC2H8CfUSQ7NxMMSxjJhucdFlL7WOTA-m5HJDUBFfACCBlqNB5A2ruV3loh14H-tGaHEq1FevlWtlNiFpF42XlJVv1XlRDtj6jaB60n1VGMpGzeXZ7T8Gtq8P-b5NgMBMFCmBHlXhbjd6TxAs35SudrQDwa4pQHsGVlQZvWK1QI_Zz7HtpuzEYW875NIxbCwRc4qQp-FQzQ5DYGsi166TY6SQeUIX5HAKnAxxs3d8JBkY0pdDMcIKS09jMXSR4K9PVJE'),
        ],        
      ),      
    );    
  }
}

class _PromotionCard extends StatelessWidget {
  final String imageUrl;\\n  final String category;\\n  final String title;\\n  final String subtitle;\\n  final String deal;\\n  final String logoUrl;\\n\n  const _PromotionCard({required this.imageUrl, required this.category, required this.title, required this.subtitle, required this.deal, required this.logoUrl});\n\n  @override\n  Widget @override
  build(BuildContext context) {\n    return Container(\n      decoration: BoxDecoration(color: const Color(0xFF1c2632), borderRadius: BorderRadius.circular(16)),      
      child: Column(\n        children: [          
          Container(\n            height: 180,            
            decoration: BoxDecoration(\n              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),              
              image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),              
            ),            
            child: Stack(\n              children: [                
                Positioned(top: 16, left: 16, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.black.withOpacity(0.5), borderRadius: BorderRadius.circular(99)), child: Text(category, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)))),                
                Positioned(bottom: 16, right: 16, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: const Color(0xFF137fec), borderRadius: BorderRadius.circular(12)), child: Text(deal, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold)))),                
              ],              
            ),            
          ),          
          Padding(\n            padding: const EdgeInsets.all(16.0),            
            child: Column(\n              children: [                
                Row(\n                  mainAxisAlignment: MainAxisAlignment.spaceBetween,                  
                  children: [                    
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)), Text(subtitle, style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12))]),                    
                    CircleAvatar(backgroundImage: NetworkImage(logoUrl)),                    
                  ],                  
                ),                
                const SizedBox(height: 16),                
                Row(\n                  children: [                    
                    const Icon(Icons.favorite, color: Colors.red, size: 20),                    
                    const SizedBox(width: 4),                    
                    Text('1.2k', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),                    
                    const SizedBox(width: 16),                    
                    const Icon(Icons.share, color: Color(0xFF137fec), size: 20),                    
                    const Spacer(),                    
                    ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF137fec), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99))), child: const Text('Claim Deal')),                    
                  ],                  
                ),                
              ],              
            ),            
          ),          
        ],        
      ),      
    );    
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override\n  Widget @override
  build(BuildContext context) {\n    return BottomAppBar(\n      color: const Color(0xFF1c2632),\n      shape: const CircularNotchedRectangle(),\n      notchMargin: 8,\n      child: Row(\n        mainAxisAlignment: MainAxisAlignment.spaceAround,\n        children: [\n          _buildNavItem(Icons.home, 'Home', false, context),\n          _buildNavItem(Icons.local_offer, 'Promos', true, context),\n          const _ScanButton(),
          _buildNavItem(Icons.history, 'History', false, context),\n          _buildNavItem(Icons.person, 'Profile', false, context),\n        ],\n      ),\n    );\n  }\n
  Widget _buildNavItem(IconData icon, String label, bool isActive, BuildContext context) {\n    final color = isActive ? Theme.of(context).primaryColor : Colors.grey[400];\n    return InkWell(\n      onTap: () {},\n      borderRadius: BorderRadius.circular(24),\n      child: Padding(\n        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),\n        child: Column(\n          mainAxisSize: MainAxisSize.min,\n          children: [\n            Icon(icon, color: color, fill: isActive ? 1.0 : 0.0),
            const SizedBox(height: 4),\n            Text(label, style: GoogleFonts.plusJakartaSans(color: color, fontSize: 10, fontWeight: FontWeight.bold)),\n          ],\n        ),\n      ),\n    );
  }
}

class _ScanButton extends StatelessWidget {
  const _ScanButton();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          onPressed: () {},
          backgroundColor: Theme.of(context).primaryColor,
          child: const Icon(Icons.qr_code_scanner, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text('Scan', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold))
      ],
    );
  }
}
