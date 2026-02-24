
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111418),
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAXFXoZB0auIJTDR8ot9Ix8Vz6LHHdOoy2Xo9xfT0z_0jmhSNh6CB5D6pJFdsEnsKvItN6OiYzciMUH419fQ1DHzTg2Ci6nvUffknRxBzaFES-0UYAncMk8LjqWrFXazn6qTqDYcJ3aSPYQUDBcz0Z-GGZXUS7EJtpr922PMj_k_chuC4JHiIYf9sQikBAh1qHc0Eudc_wdKFIkmR8jAQctugOv4SHxRjd1DmgNew7rtWXUV55tA-G8FfxtnSQ1mUwGblmUOHIhVHY'),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: GoogleFonts.plusJakartaSans(
                color: const Color(0xFF94A3B8),
                fontSize: 12,
              ),
            ),
            Text(
              'Suasdey, Dara! 👋',
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications,
                  color: Colors.white,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 12, right: 12),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF1c2127), width: 1.5),
                ),
              )
            ],
          )
        ],
      ),
      body: ListView(
        children: [
          const BalanceCard(),
          const QuickActions(),
          const Promos(),
          const RecentTransactions(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0x90111418),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF137fec),
        unselectedItemColor: const Color(0xFF94A3B8),
        selectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight.w500,
          fontSize: 10,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner, color: Colors.transparent),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Cards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF137fec),
        child: const Icon(Icons.qr_code_scanner, size: 32),
        elevation: 4,
        shape: const CircleBorder(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1c2127),
              Color(0xFF111418),
            ],
          ),
          border: Border.all(color: const Color(0xFF283039)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Main Account',
                          style: GoogleFonts.plusJakartaSans(
                            color: const Color(0xFF94A3B8),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0x1A137fec),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'USD',
                            style: GoogleFonts.plusJakartaSans(
                              color: const Color(0xFF137fec),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '\$1,240.50',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.visibility,
                          color: Color(0xFF94A3B8),
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(
                  Icons.qr_code_2,
                  color: Colors.red,
                  size: 28,
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: Color(0x1AFFFFFF)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '•••• 4829',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFF94A3B8),
                    fontSize: 12,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.content_copy,
                      color: Color(0xFF137fec),
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Copy Number',
                      style: GoogleFonts.plusJakartaSans(
                        color: const Color(0xFF137fec),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildActionItem(context, Icons.arrow_outward, 'Send'),
          _buildActionItem(context, Icons.call_received, 'Receive'),
          _buildActionItem(context, Icons.qr_code_scanner, 'Scan', isPrimary: true),
          _buildActionItem(context, Icons.smartphone, 'Top-up'),
        ],
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String label, {bool isPrimary = false}) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: isPrimary ? null : const Color(0xFF283039),
            gradient: isPrimary
                ? const LinearGradient(
              colors: [Color(0xFF137fec), Color(0xFF4B89DA)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : null,
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            color: isPrimary ? Colors.white : const Color(0xFF94A3B8),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class Promos extends StatelessWidget {
  const Promos({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Promos for you',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'See All',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFF137fec),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 144,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              children: const [
                PromoCard(
                  imageUrl:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuDrhd-vqZZxci7il8FRthDFesOQfa66Gc1r0hE2s6jLdjl4N1fDeARYzSiXz9sWOqKsfOENGQBv5F6i08UgGO8pQsDBQs1Cflj7LqoCpX07iUMRMYS6TA1flAec103dOSLva4ixOh4jYsqSDPNU4b8xpK8I0F7PWF-Og5bLKuKnaJJS1b6ABtOCcMOYV50dfk0sYlUT7VoP3Ufr2UG_7PKMizXNHyhEPamvW2-9WnFgbpT4mkUgtIJVtutJuQmpigvlNrQUj5Gz_5Y',
                  tag: 'HOT DEAL',
                  tagColor: Colors.red,
                  title: '50% Off at Brown Coffee',
                  subtitle: 'Use KHQR to pay',
                ),
                PromoCard(
                  imageUrl:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuDGdR-sYfXVo7iPJaEQ5QYzcpT9PoXK3yjAOx4Nq2B-JMiVHtKeUTBNmmGkmR9JoljMVli58hLixociwV0BuZBwdGiTZm8yjJmYQJ1EuFKON3lxqsgSxQpnhkboQ98vraKZ4IYZKc2NqIIQV4UVb2tsmxg3fKxq0LMszr3NpgJX1kkuGZAoreoFIheiUiBueNd3W58cSRaVSfTFkQXggdcOWvf3szfKI26pzVuqiuZ1A-CCc1aqLxz8swP3YpQd4X-d3TIsCxa0Ypc',
                  tag: 'GIVEAWAY',
                  tagColor: Colors.blue,
                  title: 'Win a Trip to Koh Rong!',
                  subtitle: 'Every \$10 transfer counts',
                ),
                PromoCard(
                  imageUrl:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuDY5Ch4z2sjqCcF7MOOgRPqM8sPEgrSxfrcTunpbNLcnUKsVza_45IxIHeVPlBloXqRCVeSKXe1W7yNIZasjKoMxcyEbmuuykxc8SW1Odk_Xy7sRRrgPr3JE51J8t9jiJnbuVHbOduacinpGgR11wMDqMGHLaE1XCfqBJfC18MZ76RithD9ZhZKNf4Nls15dqwftVhHPUomJSXs1f8LyuHBsxe6Txmb2ya-YZTu2ipccQFm-QL1nVB2Jx-wfQ1uUMF6g2_EvphmWjw',
                  tag: 'LIFESTYLE',
                  tagColor: Colors.purple,
                  title: 'Buy 1 Get 1 Free',
                  subtitle: 'Major Cineplex weekend tickets',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PromoCard extends StatelessWidget {
  final String imageUrl;
  final String tag;
  final Color tagColor;
  final String title;
  final String subtitle;

  const PromoCard({
    super.key,
    required this.imageUrl,
    required this.tag,
    required this.tagColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 288,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.4),
            BlendMode.darken,
          ),
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: tagColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tag,
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white70,
                    fontSize: 12,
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

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Transactions',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Icon(Icons.calendar_month, color: Colors.white),
            ],
          ),
          const SizedBox(height: 16),
          _buildTransactionItem(
            context,
            imageUrl:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAjuEhF0ZGeE8OdBsB1vC-hhPy5WTkxzr2GzsE9im3Lm4IvFcgnV2N_rhc8zsCRbXpEaNjoOHWTUe9MIW5nhjMy_CHUDigJiw0hRU_yk_j2gPG7Cq4lCFA5ZlyDX6YhPSpIhtmQl2D1hofPE9Oh5_n8ESYMB7FJTKPlq9zuuk_dv9g1h69YSvO6ChwW6m-DTFUANOBsqxY2iH1APi0EEt6Yu-YcfXC_jrz4nWs5mLRbc3XiA7JFlDvE-ukVf27SnGzRQIUEzbR7xGM',
            title: 'Starbucks Coffee',
            subtitle: 'Today, 8:45 AM',
            amount: '-\$4.50',
          ),
          _buildTransactionItem(
            context,
            icon: Icons.account_balance,
            iconColor: Colors.blue,
            title: 'Transfer from Mom',
            subtitle: 'Yesterday, 10:20 PM',
            amount: '+\$100.00',
            amountColor: Colors.green,
          ),
          _buildTransactionItem(
            context,
            icon: Icons.local_taxi,
            iconColor: Colors.green,
            title: 'Grab Ride',
            subtitle: 'Oct 24, 6:30 PM',
            amount: '-\$2.50',
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(
      BuildContext context, {
        String? imageUrl,
        IconData? icon,
        Color? iconColor,
        required String title,
        required String subtitle,
        required String amount,
        Color? amountColor,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1c2127),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF283039)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: iconColor?.withOpacity(0.1) ?? Colors.white,
                ),
                child: imageUrl != null
                    ? ClipOval(
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    width: 24,
                    height: 24,
                  ),
                )
                    : Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.plusJakartaSans(
                      color: const Color(0xFF94A3B8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text(
            amount,
            style: GoogleFonts.plusJakartaSans(
              color: amountColor ?? Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
