import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SavingsGoalsScreen extends StatelessWidget {
  const SavingsGoalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF191022),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                _Header(),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TotalBalanceCard(),
                      SizedBox(height: 32),
                      _GoalsSection(),
                      SizedBox(height: 32),
                      _RecentActivity(),
                      SizedBox(height: 120), // For nav bar spacing
                    ],
                  ),
                ),
              ],
            ),
          ),
          _FloatingAddButton(),
          _BottomNavBar(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [Color(0xFF7f13ec), Colors.purple]),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                 child: ClipOval(
                  child: Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuBDpiSDyE1OKonD-UwwEqjzLYhUEZ5D0aDaa1P-UEHwo6760EMuEG8rWo4nanZ_NzYtWjGbxlH9QhQvSE_COzWjFP6kDJ67zTGZiZcy0IkGLqshi1us-pie2MZ0KdrPejtJ414-ExwDAXpzYuOeIoUWGBHxXWthXUd52tHP1rE4Wky7sTyjivNOfaWmUUdKiBvnXGPQ_RzCuROJWBOmvAX7c9iuDIQkhZ7kS8NGIHG2tiUmSFTy4ARelZq10P69aCGpqjwcAHWud_M', fit: BoxFit.cover),
                ), 
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good Morning,', style: GoogleFonts.spaceGrotesk(color: Colors.grey[400], fontSize: 12)),
                  Text('Dara ⚡️', style: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              )
            ],
          ),
          CircleAvatar(
            backgroundColor: const Color(0xFF241a30),
            child: Icon(Icons.notifications, color: Colors.grey[300]),
          ),
        ],
      ),
    );
  }
}

class _TotalBalanceCard extends StatelessWidget {
  const _TotalBalanceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF7f13ec),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xFF7f13ec).withOpacity(0.3), blurRadius: 20, spreadRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('TOTAL STASHED', style: GoogleFonts.spaceGrotesk(color: Colors.white.withOpacity(0.8), letterSpacing: 1, fontWeight: FontWeight.w500)),
              Icon(Icons.visibility, color: Colors.white.withOpacity(0.8), size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text('\$3,450.00', style: GoogleFonts.spaceGrotesk(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.trending_up, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Text('+12% this month', style: GoogleFonts.spaceGrotesk(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _GoalsSection extends StatelessWidget {
  const _GoalsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Your Goals', style: GoogleFonts.spaceGrotesk(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('View All', style: GoogleFonts.spaceGrotesk(color: const Color(0xFF7f13ec), fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _GoalCard(emoji: '🏍️', title: 'Dream Ride', target: '\$2,500', current: '\$1,875', percentage: 0.75, color: const Color(0xFF7f13ec)),
            _GoalCard(emoji: '💻', title: 'MacBook Pro', target: '\$2,000', current: '\$600', percentage: 0.30, color: Colors.pink),
            _GoalCard(emoji: '✈️', title: 'Trip to BKK', target: '\$500', current: '\$450', percentage: 0.90, color: Colors.cyan),
            _GoalCard(emoji: '📱', title: 'iPhone 16', target: '\$1,200', current: '\$120', percentage: 0.10, color: Colors.green),
          ],
        ),
        const SizedBox(height: 16),
        const _AddNewGoalCard(),
      ],
    );
  }
}

class _GoalCard extends StatelessWidget {
  final String emoji, title, target, current;\\n  final double percentage;\\n  final Color color;\\n\n  const _GoalCard({required this.emoji, required this.title, required this.target, required this.current, required this.percentage, required this.color});\n\n  @override\n  Widget @override
  build(BuildContext context) {\n    return Container(\n      padding: const EdgeInsets.all(16),\n      decoration: BoxDecoration(\n        color: const Color(0xFF241a30), 
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3a2d4a))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [\n          CircleAvatar(backgroundColor: color.withOpacity(0.2), radius: 28, child: Text(emoji, style: const TextStyle(fontSize: 24))),          
          const SizedBox(height: 12),          
          Text(title, style: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),          
          Text('Target: $target', style: GoogleFonts.spaceGrotesk(color: Colors.grey[400], fontSize: 12)),          
          const Spacer(),          
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(current, style: GoogleFonts.spaceGrotesk(color: color, fontWeight: FontWeight.bold, fontSize: 18)), Text('${(percentage * 100).toInt()}% ', style: GoogleFonts.spaceGrotesk(color: Colors.grey[300], fontSize: 12))]),          
          const SizedBox(height: 8),          
          LinearProgressIndicator(value: percentage, backgroundColor: Colors.grey[800], valueColor: AlwaysStoppedAnimation<Color>(color)),          
        ],\n      ),      
    );    
  }
}

class _AddNewGoalCard extends StatelessWidget {
  const _AddNewGoalCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(border: Border.all(color: const Color(0xFF7f13ec).withOpacity(0.5), width: 2, style: BorderStyle.solid), borderRadius: BorderRadius.circular(16)),
      child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add, color: Color(0xFF7f13ec)), SizedBox(width: 8), Text('Create New Goal', style: TextStyle(color: Color(0xFF7f13ec), fontWeight: FontWeight.bold))]),
    );
  }
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [\n        Text('Recent Stashed', style: GoogleFonts.spaceGrotesk(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),\n        const SizedBox(height: 16),        
        _ActivityItem(emoji: '🏍️', title: 'Dream Ride', subtitle: 'Auto-save', amount: '+\$50.00', color: const Color(0xFF7f13ec).withOpacity(0.2)),\n        const SizedBox(height: 12),        
        _ActivityItem(emoji: '✈️', title: 'Trip to BKK', subtitle: 'Manual deposit', amount: '+\$100.00', color: Colors.cyan.withOpacity(0.2)),\n      ],\n    );    
  }
}

class _ActivityItem extends StatelessWidget {
  final String emoji, title, subtitle, amount;\\n  final Color color;\\n\n  const _ActivityItem({required this.emoji, required this.title, required this.subtitle, required this.amount, required this.color});\n\n  @override\n  Widget @override
  build(BuildContext context) {\n    return Container(\n      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),\n      decoration: BoxDecoration(color: const Color(0xFF241a30), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFF3a2d4a))),\n      child: Row(\n        children: [\n          CircleAvatar(backgroundColor: color, child: Text(emoji, style: const TextStyle(fontSize: 20))),\n          const SizedBox(width: 12),          
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: GoogleFonts.spaceGrotesk(color: Colors.white, fontWeight: FontWeight.bold)), Text(subtitle, style: GoogleFonts.spaceGrotesk(color: Colors.grey[400], fontSize: 12))]),\n          const Spacer(),\n          Text(amount, style: GoogleFonts.spaceGrotesk(color: const Color(0xFF7f13ec), fontWeight: FontWeight.bold, fontSize: 16)),\n        ],\n      ),\n    );\n  }
}

class _FloatingAddButton extends StatelessWidget {
  const _FloatingAddButton();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100,
      right: 20,
      child: FloatingActionButton(
        onPressed: (){},
        backgroundColor: const Color(0xFF7f13ec),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
         padding: const EdgeInsets.symmetric(vertical: 8), 
         decoration: BoxDecoration(color: const Color(0xFF191022).withOpacity(0.95), border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1)))),
         child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [\n            _buildNavItem(Icons.home, 'Home', false, context),\n            _buildNavItem(Icons.credit_card, 'Cards', false, context),\n            _buildNavItem(Icons.savings, 'Goals', true, context, isCentral: true),\n            _buildNavItem(Icons.analytics, 'Stats', false, context),\n            _buildNavItem(Icons.person, 'Profile', false, context),\n          ],\n        ),        
      ),      
    );    
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, BuildContext context, {bool isCentral = false}) {\n    final color = isActive ? Theme.of(context).primaryColor : Colors.grey[400];\n    if (isCentral) { return Column(mainAxisSize: MainAxisSize.min, children: [const SizedBox(height: 12), Text(label, style: GoogleFonts.spaceGrotesk(color: color, fontSize: 10, fontWeight: FontWeight.bold))]); } \n    return InkWell(\n      onTap: () {},\n      borderRadius: BorderRadius.circular(24),\n      child: Padding(\n        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),\n        child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, color: color), const SizedBox(height: 4), Text(label, style: GoogleFonts.spaceGrotesk(color: color, fontSize: 10))]),\n      ),\n    );\n  }\n}

