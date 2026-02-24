import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RoundUpSavingsScreen extends StatefulWidget {
  const RoundUpSavingsScreen({super.key});

  @override
  State<RoundUpSavingsScreen> createState() => _RoundUpSavingsScreenState();
}

class _RoundUpSavingsScreenState extends State<RoundUpSavingsScreen> {
  bool _isRoundUpEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Column(
        children: [
          _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(0),
              children: [
                _ActivationCard(
                  isEnabled: _isRoundUpEnabled,
                  onChanged: (value) {
                    setState(() {
                      _isRoundUpEnabled = value;
                    });
                  },
                ),
                const _StatsSection(),
                const _HowItWorks(),
                const _GoalSelection(),
                const _RecentActivity(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: const _SaveChangesButton(),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 8),
      color: const Color(0xFF101922).withOpacity(0.8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(context, Icons.arrow_back, () => Navigator.of(context).pop()),
          Text('Round-Up Savings', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          _buildIconButton(context, Icons.settings, () {}),
        ],
      ),
    );
  }

  Widget _buildIconButton(BuildContext context, IconData icon, VoidCallback onPressed) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF1c2630),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}

class _ActivationCard extends StatelessWidget {
  final bool isEnabled;
  final ValueChanged<bool> onChanged;

  const _ActivationCard({required this.isEnabled, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [Color(0xFF137fec), Colors.blueAccent]),
          boxShadow: [BoxShadow(color: const Color(0xFF137fec).withOpacity(0.3), blurRadius: 20, spreadRadius: 5)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Enable Round-Up', style: GoogleFonts.inter(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Turn spare change into big dreams automatically.', style: GoogleFonts.inter(color: Colors.blue[100], fontSize: 14)),
                ],
              ),
            ),
            Switch(
              value: isEnabled,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: Colors.white.withOpacity(0.5),
              inactiveThumbColor: Colors.grey[300],
              inactiveTrackColor: Colors.black.withOpacity(0.2),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children: [
          Text('SAVED THIS MONTH', style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text('\$24.50', style: GoogleFonts.inter(color: Colors.white, fontSize: 50, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.trending_up, color: Colors.green, size: 16),
                const SizedBox(width: 4),
                Text('+12% vs last month', style: GoogleFonts.inter(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HowItWorks extends StatelessWidget {
  const _HowItWorks();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('How it works', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          Column(
            children: [
              _buildStep(Icons.coffee, 'Buy Coffee', '\$1.50 spent'),
              const Icon(Icons.arrow_downward, color: Colors.grey, size: 20),
              _buildStep(Icons.arrow_outward, 'Round Up', 'To nearest \$1'),
              const Icon(Icons.arrow_downward, color: Colors.grey, size: 20),
              _buildStep(Icons.savings, 'You Save', '\$0.50', isFinal: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStep(IconData icon, String title, String subtitle, {bool isFinal = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1c2630),
        borderRadius: BorderRadius.circular(12),
        border: isFinal ? Border.all(color: const Color(0xFF137fec), width: 2) : Border.all(color: Colors.grey[800]!)
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: isFinal ? const Color(0xFF137fec) : Colors.grey[800],
            child: Icon(icon, color: isFinal ? Colors.white : const Color(0xFF137fec)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoalSelection extends StatelessWidget {
  const _GoalSelection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Pour change into', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                TextButton(
                  onPressed: () {},
                  child: const Text('Add Goal', style: TextStyle(color: Color(0xFF137fec), fontWeight: FontWeight.bold)),
                )
              ],
            ),
          ),
          SizedBox(
            height: 200,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _GoalCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAUYata58q8XmqvkCiKrzTfR4DiMPtxGzLMP2ggcQaJ0bfTvVm7uyUczsICnoPqSL4s4GeqAyF7sqcaOrj3G7h1rD4RxmBguyEBTC9BPXApy9sKM2lL6a3QQxSF33lan2s47_hfD9XfX9njNE0YToVyXXIAi6f3eWjTwk9Fd5aqxBJuXtf2uNxqcGhY5vbjk-CDImW50GEgFPGsUb0yYt5vKe1k2ZwVCmIU-Ub4ImYQCyKn6k531ji4zyfSVdtFlG80G_sbfjl_PHA', title: 'Dream Moto', current: '\$450', total: '\$1,200', percentage: 0.45, isActive: true),
                _GoalCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA3JvshTnFMwF2wZQ0h1UHgVgOoPg_eQNFNgazubbXHWjwtJg8npm2l-0EBSUGmse2zKh53I1bpZbObL86OJbFjHUae-8npvf49U2KZDOcNoRhHXb6slENYf6eS3NJvNFWt14PDIQ6paqG_lerSowJlaqjjUmhgYUUzD6ERZqdEwIj8YNYNbzd2uqh_IYZQq0-Kz7FsFlSaCiYLOXw6ZTHfPAfL3vhtS4I0afXwHuPgxvPluyIsibDLUXMAz29sYALifdnmsjqbgUM', title: 'Kampot Trip', current: '\$30', total: '\$200', percentage: 0.15),
                _GoalCard(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBykHYVTtr-0PzoEK6G99oP_Zve5BGLQA6JeX0aPfSfAgePV4Fc5cnEoElqF86gvsss8bYdt9nRA00xvg77eRCNz09QTTD0pbj2W9K52mcKtsE9eWIil1BcvushV60N-tNi8FN-oQNWI1n9gLmMgGSAfRM7dEHFm9ATjUfB12o2i0nmjl1PUE77GKnOZut15f9EwHckFSNce5Q4kWLLC2cyfirxB5IzJY5_1HAzAieOmmr7keivHnwWCIjxbkZK8lFjdqARO33Zz1M', title: 'Uni Fees', current: '\$750', total: '\$1,000', percentage: 0.75),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final String imageUrl, title, current, total;\n  final double percentage;\n  final bool isActive;\n\n  const _GoalCard({required this.imageUrl, required this.title, required this.current, required this.total, required this.percentage, this.isActive = false});\n\n  @override\n  Widget @override
  build(BuildContext context) {\n    return Container(\n      width: 160,\n      margin: const EdgeInsets.only(right: 12),\n      padding: const EdgeInsets.all(4),\n      decoration: BoxDecoration(\n        color: const Color(0xFF1c2630),\n        borderRadius: BorderRadius.circular(24),\n        border: Border.all(color: isActive ? const Color(0xFF137fec) : Colors.transparent, width: 2)\n      ),\n      child: Column(\n        crossAxisAlignment: CrossAxisAlignment.start,\n        children: [\n          Expanded(\n            child: ClipRRect(\n              borderRadius: BorderRadius.circular(20),\n              child: Image.network(imageUrl, fit: BoxFit.cover, width: double.infinity, color: isActive ? null : Colors.grey, colorBlendMode: isActive ? null : BlendMode.saturation),              
            ),            
          ),\n          Padding(\n            padding: const EdgeInsets.all(8.0),\n            child: Column(\n              crossAxisAlignment: CrossAxisAlignment.start,\n              children: [\n                Text(title, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),\n                const SizedBox(height: 8),\n                LinearProgressIndicator(value: percentage, backgroundColor: Colors.grey[800], valueColor: AlwaysStoppedAnimation<Color>(const Color(0xFF137fec))),\n                const SizedBox(height: 4),\n                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(current, style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 10)), Text(total, style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 10))])\n              ],\n            ),\n          )\n        ],\n      ),      
    );    
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [\n          Text('Recent Round-Ups', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),\n          const SizedBox(height: 16),          
          _ActivityItem(icon: Icons.fastfood, title: 'Burger King', time: 'Today, 12:30 PM', amount: '+\$0.75', originalAmount: '\$6.25', color: Colors.red[400]!),
          _ActivityItem(icon: Icons.local_taxi, title: 'PassApp Taxi', time: 'Yesterday, 5:45 PM', amount: '+\$0.20', originalAmount: '\$1.80', color: Colors.blue[400]!),
        ],\n      ),      
    );    
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;\\n  final String title, time, amount, originalAmount;\\n  final Color color;\\n\n  const _ActivityItem({required this.icon, required this.title, required this.time, required this.amount, required this.originalAmount, required this.color});\n\n  @override\n  Widget @override
  build(BuildContext context) {\n    return Container(\n      padding: const EdgeInsets.all(12),\n      margin: const EdgeInsets.only(bottom: 8),\n      decoration: BoxDecoration(color: const Color(0xFF1c2630), borderRadius: BorderRadius.circular(12)),\n      child: Row(\n        children: [\n          CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),\n          const SizedBox(width: 12),          
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)), Text(time, style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 12))]),\n          const Spacer(),\n          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(amount, style: GoogleFonts.inter(color: const Color(0xFF137fec), fontWeight: FontWeight.bold)), Text(originalAmount, style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 12, decoration: TextDecoration.lineThrough))]),\n        ],\n      ),\n    );\n  }
}

class _SaveChangesButton extends StatelessWidget {
  const _SaveChangesButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: const Color(0xFF101922).withOpacity(0.9),
      child: ElevatedButton.icon(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 56),
          backgroundColor: const Color(0xFF137fec),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
          shadowColor: const Color(0xFF137fec).withOpacity(0.4),
          elevation: 10,
        ),
        label: Text('Save Changes', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16)),
        icon: const Icon(Icons.check_circle),
      ),
    );
  }
}
