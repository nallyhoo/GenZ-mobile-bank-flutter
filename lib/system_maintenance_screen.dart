import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SystemMaintenanceScreen extends StatelessWidget {
  const SystemMaintenanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: SafeArea(
        child: Column(
          children: [
            const _SimulatedStatusBar(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    _Illustration(),
                    SizedBox(height: 24),
                    _HeaderText(),
                    SizedBox(height: 24),
                    _MaintenanceDetailsCard(),
                  ],
                ),
              ),
            ),
            const _Footer(),
            const _HomeIndicator(),
          ],
        ),
      ),
    );
  }
}

class _SimulatedStatusBar extends StatelessWidget {
  const _SimulatedStatusBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('9:41', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          Row(
            children: const [
              Icon(Icons.signal_cellular_alt, color: Colors.white, size: 20),
              SizedBox(width: 4),
              Icon(Icons.wifi, color: Colors.white, size: 20),
              SizedBox(width: 4),
              Icon(Icons.battery_full, color: Colors.white, size: 20),
            ],
          ),
        ],
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  const _Illustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCSYsfVMKwBOz4THVzbT1BMqUu9fhTdKD8lF2HL1H8Hx8HOGpInI5fkfJjtWBWvikiaVep91yAXp1tiGeILQ8llh4BUZ4NyTNGJJ8Mvvzq_Z8gmnAB2lEgk9ZqxLsWgpcUbeI7nEto4yXOnvLdSiqc75vDzBmv1U1LWVZxWqTPV4Pk5JKf7johkaId9g0eqNZkG5z-4gpUvdZVcvl-fGGxPdwApddo31mm4bcBV_JW4QDHXqznMKSsLaa4LwQulWSwk5HVoEiPDlks'),
        ),
      ),
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'We\'re polishing the app',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'To bring you better features and faster speeds, we are currently performing scheduled maintenance.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.grey[400],
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _MaintenanceDetailsCard extends StatelessWidget {
  const _MaintenanceDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1c2936),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[800]!.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFF137fec).withOpacity(0.1),
                child: const Icon(Icons.schedule, color: Color(0xFF137fec)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('MAINTENANCE WINDOW', style: TextStyle(color: Color(0xFF137fec), fontSize: 10, fontWeight: FontWeight.bold)),
                  Text('Scheduled downtime', style: TextStyle(color: Colors.grey[400])),
                ],
              )
            ],
          ),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Start Time', style: TextStyle(color: Colors.grey[500])),
                  const Text('Today, 02:00 AM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('End Time', style: TextStyle(color: Colors.grey[500])),
                  const Text('Today, 04:00 AM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
             borderRadius: BorderRadius.circular(10),
             child: const LinearProgressIndicator(value: 0.75, backgroundColor: Colors.grey, valueColor: AlwaysStoppedAnimation(Color(0xFF137fec))),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Status: Upgrading...', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF137fec).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Expected Back 04:05 AM', style: TextStyle(color: Color(0xFF137fec), fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ],
          )
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF137fec),
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            icon: const Icon(Icons.call, color: Colors.white),
            label: const Text('Call Support (+855 12 345 678)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.public, color: Colors.grey, size: 20),
            label: const Text('Check Status Online', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class _HomeIndicator extends StatelessWidget {
  const _HomeIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 134,
      height: 5,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey[600],
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
