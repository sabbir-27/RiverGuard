import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class SponsorsPage extends StatelessWidget {
  const SponsorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 1200;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2))
            ],
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            toolbarHeight: 80,
            title: InkWell(
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
              child: Row(
                children: [
                  const Icon(Icons.waves, color: Color(0xFF003D7C), size: 30),
                  const SizedBox(width: 10),
                  Text(
                    'RiverGuard',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).primaryColor,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            actions: isMobile
                ? null
                : [
                    _navButton(context, 'Home', '/'),
                    _navButton(context, 'About Us', '/about'),
                    _navButton(context, 'AUV Overview', '/auv'),
                    _navButton(context, 'Our Team', '/team'),
                    _navButton(context, 'Sponsors', '/sponsors'),
                    _navButton(context, 'Media', '/media'),

                    const SizedBox(width: 10),
                    // Professional Contact Us Button
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/contact'),
                        icon: const Icon(Icons.contact_support_outlined, size: 18),
                        label: const Text('Contact Us', style: TextStyle(fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Center(
                      child: Container(
                        width: 150,
                        height: 40,
                        margin: const EdgeInsets.only(right: 15),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search...',
                            hintStyle: TextStyle(fontSize: 12, color: Colors.grey[600]),
                            prefixIcon: Icon(Icons.search, size: 16, color: Colors.grey[600]),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.only(bottom: 12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
          ),
        ),
      ),
      drawer: isMobile ? const CustomDrawer() : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context, isMobile),
            _buildSponsorsGrid(context, isMobile),
            _buildCta(context, isMobile),
            _buildFooter(context, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 80 : 140),
      color: const Color(0xFF0F172A),
      child: Column(
        children: [
          const Text(
            'OUR PARTNERS',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.bold, letterSpacing: 2),
          ),
          const SizedBox(height: 16),
          Text(
            'The Organizations Powering Innovation',
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSponsorsGrid(BuildContext context, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      child: Wrap(
        spacing: 60,
        runSpacing: 60,
        alignment: WrapAlignment.center,
        children: [
          _sponsorLogo('BUBT', 'Title Sponsor'),
          _sponsorLogo('TENYX', 'AI Partner'),
          _sponsorLogo('SOLIDWORKS', 'CAD Software Partner'),
          _sponsorLogo('NVIDIA', 'Compute Partner'),
          _sponsorLogo('BLUE ROBOTICS', 'Thruster Provider'),
          _sponsorLogo('SPARKFUN', 'Electronics Partner'),
        ],
      ),
    );
  }

  Widget _sponsorLogo(String name, String type) {
    return Column(
      children: [
        Container(
          width: 250,
          height: 150,
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Center(
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: Color(0xFF0F172A)),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(type, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCta(BuildContext context, bool isMobile) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100),
      color: const Color(0xFFF8FAFC),
      width: double.infinity,
      child: Column(
        children: [
          const Text('BECOME A SPONSOR', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
          const SizedBox(height: 16),
          const Text('Help us shape the future of marine robotics.', style: TextStyle(fontSize: 20)),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushReplacementNamed(context, '/contact'),
            icon: const Icon(Icons.handshake_outlined),
            label: const Text('Contact for Sponsorship', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF003D7C),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFF0F172A),
      padding: const EdgeInsets.symmetric(vertical: 40),
      width: double.infinity,
      child: const Center(
        child: Text('© 2024 RiverGuard. Built with Excellence.', style: TextStyle(color: Colors.white54)),
      ),
    );
  }

  Widget _navButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, route),
        style: TextButton.styleFrom(foregroundColor: const Color(0xFF1E293B)),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
      ),
    );
  }
}
