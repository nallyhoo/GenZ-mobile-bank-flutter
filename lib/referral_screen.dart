import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReferralScreen extends StatefulWidget {
  const ReferralScreen({super.key});

  @override
  State<ReferralScreen> createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: -5, end: 5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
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
          'Referral Program',
          style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _animation.value),
                      child: child,
                    );
                  },
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuB5V0rU0gTERPyUE-ORqEJylLiAwL-YOwEPAPWp-qFdAuY4UQtDAsN2goEQH_as-zOqDbV_SEJXRht9FfhJi3JxLW_6h8DHOf-eob3pvLzPTZ1f43y-ZXYyf4hurIo8zYJ2svZx5voDJtchaJtC8znvKemdo9MnRFTQZ1lBQe33ufZIemRdFnc1FPGYo6iOX82N5zMib7aSixisGAukN152XoxxroU3BMsT09oJ4Vcs9Ki47s2AckIU90aAxMveVWEkYtjyw15_I2c',
                    height: 192,
                  ),
                ),
                const SizedBox(height: 16),
                Text('Invite & Earn 💸', style: GoogleFonts.plusJakartaSans(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    'Get \$5 for every friend who joins the squad!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 14),
                  ),
                ),
                const SizedBox(height: 24),
                const _ReferralCodeCard(),
                const SizedBox(height: 32),
                const _SocialShare(),
                const SizedBox(height: 32),
                const _Leaderboard(),
                const SizedBox(height: 100), // Space for floating action button
              ],
            ),
          ),
          const _InviteButton(),
        ],
      ),
    );
  }
}

class _ReferralCodeCard extends StatelessWidget {
  const _ReferralCodeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1c252e),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!)
      ),
      child: Column(
        children: [
          Text('YOUR REFERRAL CODE', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          Container(
             padding: const EdgeInsets.only(left: 24, top: 2, bottom: 2, right: 2),
             decoration: BoxDecoration(
              color: const Color(0xFF101922),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: Colors.grey[700]!, style: BorderStyle.solid, width: 2)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('GENZ-8821', style: GoogleFonts.sourceCodePro(color: const Color(0xFF137fec), fontSize: 20, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(12),
                    backgroundColor: const Color(0xFF137fec),
                  ),
                  child: const Icon(Icons.content_copy, size: 20, color: Colors.white,),
                )
              ],
            ),
          ),
            const SizedBox(height: 8),
            Text('Tap copy button to share', style: GoogleFonts.plusJakartaSans(color: Colors.grey[500], fontSize: 10)),
        ],
      ),
    );
  }
}

class _SocialShare extends StatelessWidget {
  const _SocialShare();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Share the hype via', style: GoogleFonts.plusJakartaSans(color: Colors.grey[300], fontSize: 14, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(const Color(0xFF229ED9), 'Tg'),
            const SizedBox(width: 24),
            _buildSocialButton(Colors.white, 'Tk', isDark: true),
            const SizedBox(width: 24),
            _buildSocialButton(const Color(0xFF1877F2), 'Fb'),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(Color color, String text, {bool isDark = false}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Text(text, style: GoogleFonts.plusJakartaSans(color: isDark ? Colors.black: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
        ),
        const SizedBox(height: 8),
        Text(text == 'Tg' ? 'Telegram' : text == 'Tk' ? 'TikTok' : 'Facebook', style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _Leaderboard extends StatelessWidget {
  const _Leaderboard();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
         Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Top Referrers 🏆', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('View All', style: GoogleFonts.plusJakartaSans(color: const Color(0xFF137fec), fontWeight: FontWeight.bold, fontSize: 12)),
            ],          
        ),
        const SizedBox(height: 16),
        _buildRankItem('🥇', 'Sopheak K.', 'Invited 90 friends', '\$450', 'https://lh3.googleusercontent.com/aida-public/AB6AXuDNVyBi0L9sBFWZFZTX1M9O3AkhaHIBWmRbguuVML1ItX3sjpkIGaI__EWUIciUjGvJBdeoUCVfrM6rm2Hoc0ZvzY1PBncnC7vkP_vR4isUgJrVZkU-uUK17e7xEOdF3MH6nSFT20leRW0ig2XERPRYr6U6xGu1syVa7n87j-YiAx6SZleytHiH8QgT1eeVM998Nj_NbsECnSSu2dpTCioEJwfWUd34dRe9KARjBbh5bc5Ugoeu4Z959w-4hIC3h5OF4dO5F2SehAg', isFirst: true),
        const SizedBox(height: 12),
        _buildRankItem('🥈', 'Dara R.', 'Invited 64 friends', '\$320', 'https://lh3.googleusercontent.com/aida-public/AB6AXuABxZn-8nseZ3o6LymuwB5s9zENfoMB7W7bZT8WgCH-JzuEcm8hXZD_eTRqp0yYY3xxrJRRyhO_Bfa9K2--9Jp6zLXmMsTf8ESkry63fkpPGzpTTVi8BkOi3O3A8-xtSLdq-I9JoLzD9QaWcEK2Kgc1E4XjCDrTDRwlIpakB3VTIZfZgAyFbExze-2JCWSSr4IcUa_8SfOdYfkyv-lX0xhBqa2iIfn2rQT-gxPOEqeMgTk53hJ7LYQeqqNLzCEDwwzpftqj4jHXOdk'),
        const SizedBox(height: 12),
        _buildRankItem('🥉', 'Vanna L.', 'Invited 42 friends', '\$210', 'https://lh3.googleusercontent.com/aida-public/AB6AXuBxXfxKnIPjoEiFR21dCZ3F2cz7v7ynWknYzxghxfdTpktgyzgi5waKICnBW0HQ2XKIwVmZLu617EFi-sZI4e5T5kChx2l36PQSUJmKFTiLLgSm6plCDE1mTrTeDwcKO2OPjGuNnISnqEagxZIx4nqnVlGQAX02ZW1GnXAWwkHMidHB03jdhUoNj1G6Gl7W1oAp0C4vEb-avv58rxDVBP_GHC2QtY7mxIxyWe-NIJbt1P1wWl_h5BPjd_wUDhzt-tZynWjvggPxkOs'),
      ],
    );
  }

  Widget _buildRankItem(String rank, String name, String subtitle, String earnings, String avatarUrl, {bool isFirst = false}) {
    final color = isFirst ? const Color(0xFFFFD700) : Colors.grey[700];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isFirst ? color!.withOpacity(0.1) : const Color(0xFF1c252e),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color!.withOpacity(0.3))
      ),
      child: Row(
        children: [
          Text(rank, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 8),
          CircleAvatar(backgroundImage: NetworkImage(avatarUrl)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: GoogleFonts.plusJakartaSans(color: Colors.grey[400], fontSize: 12)),
            ],
          ),
          const Spacer(),
           Container(
             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
             decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: color.withOpacity(0.3))
            ),
            child: Text(earnings, style: GoogleFonts.plusJakartaSans(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
           )
        ],
      ),
    );
  }
}

class _InviteButton extends StatelessWidget {
  const _InviteButton();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
            backgroundColor: const Color(0xFF137fec),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
            shadowColor: const Color(0xFF137fec).withOpacity(0.4),
            elevation: 10,
          ),
          icon: const Icon(Icons.contacts, color: Colors.white),
          label: Text('Invite Contacts', style: GoogleFonts.plusJakartaSans(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ),
    );
  }
}
