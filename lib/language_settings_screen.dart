import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LanguageSettingsScreen extends StatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  State<LanguageSettingsScreen> createState() => _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState extends State<LanguageSettingsScreen> {
  String _selectedLanguage = 'km';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101922).withOpacity(0.9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Language Settings', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(20.0),
            children: [
              Text(
                'Select your preferred language',
                style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
              ),
              const SizedBox(height: 24),
              _LanguageOption(
                nativeName: 'ខ្មែរ',
                englishName: 'Khmer',
                flagUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAMhtON2dq77ZlZl4NQRetBIE8HZw5qxC7eqP7zw58VYgCDIZSXOc6Jr3fx0AF_ZaPxLTP588Q0h66-oN9YTQysbQLTeeLK4CgGehqiGCpkqbCcGBXs-q_Q3zYL7Vme_edfNkkBZ5GJzZCZCiQEGJcsVBxOOHkIpLiKfmLbVlHRMxW_Z2ziqahzHFsvLgKFM9b7Z28RipWF5oCP8pJT11eUW0lRJ3r3aiu-ucZrHF7ra1tU3jBGzb9vzMaxCJQi_xYKR1V1e8F44Vo',
                value: 'km',
                groupValue: _selectedLanguage,
                onChanged: (value) => setState(() => _selectedLanguage = value!),
              ),
              const SizedBox(height: 16),
              _LanguageOption(
                nativeName: 'English',
                englishName: 'International',
                flagUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCNiBCxigXRNfwN8fS1tvdYdpVeVWaxx9oFtNZhM9ZXk4DNacCp577cC-xRykywGlIi6hfQd8d1ffIS9KNxWKUZK976SEyWJWP2qHe--6M0sM_UF-7JkD2Td_AJ-MwbFEhLYOQa-PYDirwb8jvUZtonlSESas0_ljVmhdMonl5VysBxD3A4gLd2S6_A3eoM-6HRjJ63pVwUypYC-WXxRg6NkeNOrtRCIbf94FofGMwWiEjQgT9Y7cAXvvG6_eJ3pnNZPy7BBbk-GEA',
                value: 'en',
                groupValue: _selectedLanguage,
                onChanged: (value) => setState(() => _selectedLanguage = value!),
              ),
              const SizedBox(height: 24),
              const _InfoCard(),
              const SizedBox(height: 100), // For floating button
            ],
          ),
          const _BottomActionBar(),
        ],
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String nativeName;
  final String englishName;
  final String flagUrl;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const _LanguageOption({
    required this.nativeName,
    required this.englishName,
    required this.flagUrl,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF137fec).withOpacity(0.1) : const Color(0xFF1e2832),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF137fec) : Colors.grey[800]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(flagUrl),
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nativeName, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                Text(englishName, style: GoogleFonts.inter(color: isSelected ? const Color(0xFF137fec) : Colors.grey[400], fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
            const Spacer(),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 24, 
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF137fec) : Colors.transparent,
                border: Border.all(color: isSelected ? const Color(0xFF137fec) : Colors.grey[600]!, width: 2),
              ),
              child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
            )
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1e2832).withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: Color(0xFF137fec), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Changing the language will update the entire application interface. Some banking terms may remain in their original legal format.',
              style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  const _BottomActionBar();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color(0xFF101922), const Color(0xFF101922).withOpacity(0)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Text('Save Changes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          label: const Icon(Icons.arrow_forward, size: 20),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF137fec),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: const StadiumBorder(),
            elevation: 5,
          ),
        ),
      ),
    );
  }
}
