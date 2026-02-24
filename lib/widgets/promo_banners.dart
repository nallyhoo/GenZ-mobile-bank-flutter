
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PromoBanners extends StatelessWidget {
  const PromoBanners({super.key});

  @override
  Widget build(BuildContext context) {
    const cardDarkColor = Color(0xFF1c2127);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Promos for you',
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'See All',
                style: GoogleFonts.manrope(
                  color: const Color(0xFF137fec),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: const [
              PromoCard(
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDrhd-vqZZxci7il8FRthDFesOQfa66Gc1r0hE2s6jLdjl4N1fDeARYzSiXz9sWOqKsfOENGQBv5F6i08UgGO8pQsDBQs1Cflj7LqoCpX07iUMRMYS6TA1flAec103dOSLva4ixOh4jYsqSDPNU4b8xpK8I0F7PWF-Og5bLKuKnaJJS1b6ABtOCcMOYV50dfk0sYlUT7VoP3Ufr2UG_7PKMizXNHyhEPamvW2-9WnFgbpT4mkUgtIJVtutJuQmpigvlNrQUj5Gz_5Y',
                tag: 'HOT DEAL',
                tagColor: Colors.red,
                title: '50% Off at Brown Coffee',
                subtitle: 'Use KHQR to pay',
              ),
              SizedBox(width: 16),
              PromoCard(
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDGdR-sYfXVo7iPJaEQ5QYzcpT9PoXK3yjAOx4Nq2B-JMiVHtKeUTBNmmGkmR9JoljMVli58hLixociwV0BuZBwdGiTZm8yjJmYQJ1EuFKON3lxqsgSxQpnhkboQ98vraKZ4IYZKc2NqIIQV4UVb2tsmxg3fKxq0LMszr3NpgJX1kkuGZAoreoFIheiUiBueNd3W58cSRaVSfTFkQXggdcOWvf3szfKI26pzVuqiuZ1A-CCc1aqLxz8swP3YpQd4X-d3TIsCxa0Ypc',
                tag: 'GIVEAWAY',
                tagColor: Colors.blue,
                title: 'Win a Trip to Koh Rong!',
                subtitle: 'Every \$10 transfer counts',
              ),
              SizedBox(width: 16),
              PromoCard(
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDY5Ch4z2sjqCcF7MOOgRPqM8sPEgrSxfrcTunpbNLcnUKsVza_45IxIHeVPlBloXqRCVeSKXe1W7yNIZasjKoMxcyEbmuuykxc8SW1Odk_Xy7sRRrgPr3JE51J8t9jiJnbuVHbOduacinpGgR11wMDqMGHLaE1XCfqBJfC18MZ76RithD9ZhZKNf4Nls15dqwftVhHPUomJSXs1f8LyuHBsxe6Txmb2ya-YZTu2ipccQFm-QL1nVB2Jx-wfQ1uUMF6g2_EvphmWjw',
                tag: 'LIFESTYLE',
                tagColor: Colors.purple,
                title: 'Buy 1 Get 1 Free',
                subtitle: 'Major Cineplex weekend tickets',
              ),
            ],
          ),
        ),
      ],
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
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black, Colors.transparent],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: tagColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  tag,
                  style: GoogleFonts.manrope(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: GoogleFonts.manrope(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.manrope(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
