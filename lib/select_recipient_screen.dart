import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectRecipientScreen extends StatelessWidget {
  const SelectRecipientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColorDark = Color(0xFF101922);

    return Scaffold(
      backgroundColor: backgroundColorDark,
      body: Column(
        children: [
          const _Header(),
          Expanded(
            child: ListView(
              children: const [
                _RecentCarousel(),
                _AllContactsList(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFF137fec),
        icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
        label: Text(
          'Scan KHQR',
          style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    const backgroundColorDark = Color(0xFF101922);
    const primaryColor = Color(0xFF137fec);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
      color: backgroundColorDark.withOpacity(0.9),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
              Text(
                'Select Recipient',
                style: GoogleFonts.manrope(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              IconButton(
                icon: const Icon(Icons.more_horiz, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Name, phone, or Account ID',
              hintStyle: TextStyle(color: Colors.grey[500]),
              prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
              suffixIcon: IconButton(
                icon: const Icon(Icons.qr_code_scanner, color: primaryColor),
                onPressed: () {},
              ),
              filled: true,
              fillColor: Colors.grey[800],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentCarousel extends StatelessWidget {
  const _RecentCarousel();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent',
                style: GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('See all', style: TextStyle(color: primaryColor, fontSize: 12)),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: const [
              _NewContactAvatar(),
              _RecentContactAvatar(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDi_tw3WTv-68dEYgITriSAWmjWnC2kWoZ7e3__YRyEXCRmd6X9cPnJ-To_krBx8Ewc_sypWmNsuw3gnl9wBEJpb8HrQeOqh--RvgwcUj0Ivca0ZnrL0sMD7w8pPyF92mL8f7igrIqZx-raiUJbnJ7yOENRk0eDWtp_s6gTswssPdv_TLrj5A9lY2d87MhiH7YIcxlLOq_f3oq0OPwcC_RK-qj2gCVNsI4zV67mgJJ-7WWdkMUsjJNwShp82PY8dia6gdfYuV__CSA',
                  name: 'Bopha 🌸',
                  hasStory: true),
              _RecentContactAvatar(
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDo-2xJQKH2-GJdsQegqjuWDSsEJoADuhSAy7-iUSZzAy9FAU-t4IfYbeqQOyiM8ngl61JaOCEscdR3Qy5nly8nF5O3vKA-FNuKSf2pD8v_p6G_eT7SEwh3Ncw_YXHcF0XQYvrz5opw_wcEhMqV0mcD3sMrtdLzq9TgFsqAG2xxhJWqGBk9dA-WWoQEjg5w-Tg76zFT964bW7rphbXsFNGMttvMJPNftzcElctZek2LGOO3Z1zuAxx6GZKWQHm1zpkeVeUlAaw1MzM',
                name: 'Davit',
              ),
               _RecentContactAvatar(
                name: 'Sothea',
                initials: 'SO',
              ),
              _RecentContactAvatar(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuATGPZtk9j-y895gQe6gKwlT2dVvdD75vTyXKXUed_-7O9DNCwc5T2B2XPEa1k9A3ofUx6EK-VCQ35bkunyrwT_I98izZ2qc7VoudaZb2PnD-OkCKycvJ6TKBrY6hPFiXOyDnAzQDO76xgAE_n9-lq6Bt56jUA3YmcTLbbGsVgcmFGzl_P0k0LLg6NM9-CaPcnPCGK70Ui68f2hqPGdSdl70xYTu_Ky_E3Iq5zKMA32mW7y871UeAfwX1N8oD-8w5rY0pTzHh9EXmw',
                  name: 'Kanika'),
               _RecentContactAvatar(
                name: 'Amazon',
                icon: Icons.shopping_bag, 
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NewContactAvatar extends StatelessWidget {
  const _NewContactAvatar();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[800],
              border: Border.all(color: Colors.grey[600]!, width: 2, style: BorderStyle.solid),
            ),
            child: const Icon(Icons.add, color: primaryColor, size: 28),
          ),
          const SizedBox(height: 8),
          Text('New', style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}

class _RecentContactAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final String? initials;
  final IconData? icon;
  final bool hasStory;

  const _RecentContactAvatar({
    this.imageUrl,
    required this.name,
    this.initials,
    this.icon,
    this.hasStory = false,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const backgroundColorDark = Color(0xFF101922);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: icon != null ? const LinearGradient(colors: [Colors.yellow, Colors.orange]) : null,
                    image: imageUrl != null ? DecorationImage(image: NetworkImage(imageUrl!), fit: BoxFit.cover) : null,
                  ),
                child: (initials != null)
                    ? Center(
                        child: Text(
                          initials!,
                          style: GoogleFonts.manrope(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      )
                    : (icon != null)
                        ? Icon(icon, color: Colors.white, size: 28) : null,
              ),
              if (hasStory)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: backgroundColorDark, width: 2),
                    ),
                    child: const Icon(Icons.bolt, color: Colors.white, size: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(name, style: GoogleFonts.manrope(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}

class _AllContactsList extends StatelessWidget {
  const _AllContactsList();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All Contacts',
            style: GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const _ContactTile(
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCEupZ8cMg2iPiyp7ZoQDwfqa9V1hbMc5WM9vlFknXi-IIX2ECtFde_jwXvre7Ho7mqXMptetkdpYK2GNIk5HunjJkstbiPfYuZ-DIMnuGAUDjH1uHGmRtR2-eVZtCjLk6_6_NsY2VVwgNhcOYP1MrsTAVHRrfMOmveTZRI-jfjgj5lDfqzfFANMcpNiAOILve3hfVEeqcJo3dZrc9OvM-b_NUTXxU1L2kFyvlqEZpgjmdqZsmYMqy3l7CAfdH2hFzib45fYvlxFlE',
            name: 'Bopha Chan',
            detail: '012 345 678 • ABA Bank',
          ),
          const _ContactTile(
            initials: 'DS',
            name: 'Dara Sok',
            detail: '098 765 432 • Acleda',
            color: Colors.blue,
          ),
          const _ContactTile(
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDNVYDnVNl36S3qDjHUpJhkPTToIxG84yFe9ZoBKvaDRLoENOOLS7qOc7a7NU8uT5wSuoGCIU5ZRv9U0IXc524LM47eziorAdYf_MyQTBi58Y7Raih1zeEEqEtPK0BWP4Q4TtLRLtDWUvjB0OzoGT64Gb4QJMaIycAno3KzpYtLWNPD3U7Skct4r9P371K_0yqAO15tBlgcHN1Pd0O-_jukmIZtYDcRTmzwarfcoi5kHCZhQa97tKL1HlFc61nLhcpNWLCJRQ0qgSI',
            name: 'Heng Vuthy',
            detail: '010 223 998',
          ),
           const _ContactTile(
            initials: 'KO',
            name: 'Kanika Oum',
            detail: '113-554-221 • ABA',
            color: Colors.green,
          ),
           const _ContactTile(
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD4B6cSm_MZzhXLwDIYGu5cKPKmjBnpMnd_aqVCKaB-wBrDz7h09q649GxEjPuWCQRh9kHXhi53dcb5ByMlLHe3Bo-r5CkiVL5EhAcqUFmzVSUIQB0SPfYDzMq8cS8IDIrEFpG_C90QT_nJCcxLbCdk4GoRdZiVmDgYH0gmqvRGhW_5Kk8kDpVRmB6RH37nagW9UCUuOI1xhvyKizvlbg1piYE_khpqBuEfNKmKy7_uqFaubldWlS-yqILPAd3Loh26hIGtJlL2LvE',
            name: 'Leakhena',
            detail: '012 998 877 • Wing',
          ),
           const _ContactTile(
            initials: 'RT',
            name: 'Rithy Thong',
            detail: '556 009 112',
            color: Colors.indigo,
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final String name;
  final String detail;
  final Color? color;

  const _ContactTile({
    this.imageUrl,
    this.initials,
    required this.name,
    required this.detail,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
                backgroundColor: color?.withOpacity(0.3) ?? Colors.grey[800],
                child: initials != null ? Text(initials!, style: GoogleFonts.manrope(color: color ?? Colors.white, fontWeight: FontWeight.bold)) : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.manrope(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      detail,
                      style: GoogleFonts.manrope(color: Colors.grey[400], fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[600]),
            ],
          ),
        ),
      ),
    );
  }
}


class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF137fec);
    const backgroundColorDark = Color(0xFF1c2127);

    return BottomAppBar(
      color: backgroundColorDark,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, 'Home', false),
            _buildNavItem(Icons.send_money, 'Transfer', true),
            _buildNavItem(Icons.qr_code_2, 'Scan', false),
            _buildNavItem(Icons.person, 'Profile', false),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isSelected) {
    const primaryColor = Color(0xFF137fec);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isSelected ? primaryColor : Colors.grey[500]),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 12,
            color: isSelected ? primaryColor : Colors.grey[500],
          ),
        )
      ],
    );
  }
}
