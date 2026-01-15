import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Breakpoint to prevent overflow on medium screens
    final bool isMobile = MediaQuery.of(context).size.width < 1250;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                offset: const Offset(0, 4),
              )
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
                        hintStyle: TextStyle(fontSize: 14, color: Colors.grey[600]),
                        prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey[600]),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10),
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
            // 1. Hero Section
            _buildHeroSection(context, isMobile),

            // 2. Stats Section
            _buildStatsSection(context, isMobile),

            // 3. Vision & Mission Section
            _buildMissionVisionSection(context, isMobile),

            // 4. Problem & Solution Section
            _buildProblemSolutionSection(context, isMobile),

            // 5. Features Section
            _buildFeaturesSection(context, isMobile),

            // 6. Sponsors Section
            _buildSponsorsSection(context, isMobile),

            // 7. Contact CTA Section
            _buildContactCTASection(context, isMobile),

            // 8. Footer
            _buildFooter(context, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 100 : 160, horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        image: DecorationImage(
          image: const NetworkImage('https://images.unsplash.com/photo-1504333638930-c8787321eba0?auto=format&fit=crop&q=80'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            const Color(0xFF0F172A).withOpacity(0.8),
            BlendMode.multiply,
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFBB03B).withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFFBB03B).withOpacity(0.3)),
            ),
            child: const Text(
              'SMART ENVIRONMENTAL ROBOTICS',
              style: TextStyle(
                color: Color(0xFFFBB03B),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Restoring Our Waters\nwith Autonomous Innovation',
            style: isMobile
                ? Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, height: 1.1, color: Colors.white)
                : Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 64, height: 1.1, color: Colors.white, fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: const Text(
              'RiverGuard is an intelligent, eco-friendly robotic solution designed to detect and collect floating waste, protecting river ecosystems for a sustainable future.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: Colors.white70, height: 1.6),
            ),
          ),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/auv'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                  backgroundColor: const Color(0xFFFBB03B),
                  foregroundColor: const Color(0xFF0F172A),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Explore Technology', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 20),
              OutlinedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/team'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Meet the Team', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMissionVisionSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      color: const Color(0xFFF8FAFC),
      child: Column(
        children: [
          Row(
            children: [
              if (!isMobile)
                Expanded(
                  child: Container(
                    height: 450,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 40, offset: const Offset(0, 20))
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1497435334941-8c899ee9e8e9?auto=format&fit=crop&q=80',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              if (!isMobile) const SizedBox(width: 80),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'OUR VISION',
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Protecting River Ecosystems Through Intelligence',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        fontSize: isMobile ? 32 : 40,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Our vision is to create an intelligent, efficient, and eco-friendly robotic solution that protects river ecosystems and ensures clean and safe water for current and future generations.',
                      style: TextStyle(fontSize: 18, color: Color(0xFF64748B), height: 1.8),
                    ),
                    const SizedBox(height: 32),
                    _bulletPoint(Icons.eco_outlined, 'Eco-friendly waste collection'),
                    _bulletPoint(Icons.analytics_outlined, 'Continuous water health monitoring'),
                    _bulletPoint(Icons.security, 'Reducing human risk in hazardous areas'),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: () => Navigator.pushReplacementNamed(context, '/about'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Theme.of(context).primaryColor,
                        elevation: 0,
                        side: BorderSide(color: Colors.grey[200]!),
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Read Full Story', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bulletPoint(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFBB03B), size: 24),
          const SizedBox(width: 16),
          Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF0F172A))),
        ],
      ),
    );
  }

  Widget _buildProblemSolutionSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      color: Colors.white,
      child: Column(
        children: [
          const Text(
            'THE CHALLENGE',
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'Solving Real-World Water Pollution',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _problemCard('Floating Plastic', 'Targeting the massive amount of surface waste that blocks river flow.', Icons.delete_outline),
              _problemCard('Microplastics', 'Reducing the source of microplastic pollution in our drinking water.', Icons.opacity),
              _problemCard('Biodiversity Loss', 'Protecting fish and aquatic life from harmful industrial waste.', Icons.set_meal_outlined),
              _problemCard('Human Risk', 'Eliminating the need for manual cleaning in dangerous, polluted areas.', Icons.health_and_safety_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _problemCard(String title, String description, IconData icon) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF003D7C), size: 40),
          const SizedBox(height: 24),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
          const SizedBox(height: 16),
          Text(description, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF64748B), height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      color: const Color(0xFF0F172A),
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'KEY FEATURES',
            style: TextStyle(color: Color(0xFFFBB03B), letterSpacing: 2, fontWeight: FontWeight.w800, fontSize: 14),
          ),
          const SizedBox(height: 16),
          const Text(
            'Advanced Robotic Technology',
            style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _featureItem('Autonomous Navigation', Icons.gps_fixed),
              _featureItem('AI Waste Detection', Icons.camera_alt_outlined),
              _featureItem('IoT Data Dashboard', Icons.dashboard_outlined),
              _featureItem('Solar Integration', Icons.solar_power_outlined),
              _featureItem('Anti-Collision Sensors', Icons.sensors),
              _featureItem('GPS Path Control', Icons.map_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureItem(String title, IconData icon) {
    return Container(
      width: 200,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFFBB03B), size: 32),
          const SizedBox(height: 16),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, bool isMobile) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80),
      color: Colors.white,
      child: Wrap(
        spacing: isMobile ? 40 : 100,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: [
          _buildStat('6+', 'UN SDGs Supported'),
          _buildStat('100%', 'Eco-Friendly Solution'),
          _buildStat('50+', 'Dedicated Members'),
          _buildStat('24/7', 'Autonomous Monitoring'),
        ],
      ),
    );
  }

  Widget _buildSponsorsSection(BuildContext context, bool isMobile) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100),
      width: double.infinity,
      color: const Color(0xFFF8FAFC),
      child: Column(
        children: [
          const Text('OUR PARTNERS', style: TextStyle(letterSpacing: 3, fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 60),
          Wrap(
            spacing: 80,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _partnerLogo('BRAC UNIVERSITY'),
              _partnerLogo('TENYX'),
              _partnerLogo('SOLIDWORKS'),
              _partnerLogo('NVIDIA'),
            ],
          ),
          const SizedBox(height: 60),
          TextButton(
            onPressed: () => Navigator.pushReplacementNamed(context, '/sponsors'),
            child: Text('View All Sponsors →', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCTASection(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 120, horizontal: isMobile ? 20 : 100),
      color: const Color(0xFF003D7C),
      child: Column(
        children: [
          const Text(
            'READY TO INNOVATE?',
            style: TextStyle(
              color: Color(0xFFFBB03B),
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Have questions or want to collaborate?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w900,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushReplacementNamed(context, '/contact'),
            icon: const Icon(Icons.mail_outline),
            label: const Text(
              'Get In Touch',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF003D7C),
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _partnerLogo(String name) {
    return Opacity(
      opacity: 0.6,
      child: Text(
        name,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.black, letterSpacing: 2),
      ),
    );
  }

  Widget _buildFooter(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFF0F172A),
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
      width: double.infinity,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.waves, color: Colors.white, size: 32),
              const SizedBox(width: 12),
              const Text('RiverGuard',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4)),
            ],
          ),
          const SizedBox(height: 32),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: const Text(
              'Engineering the future of autonomous environmental protection through student-led innovation.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF94A3B8), fontSize: 16, height: 1.6),
            ),
          ),
          const SizedBox(height: 64),
          const Divider(color: Color(0xFF1E293B)),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _socialIcon(Icons.facebook),
              _socialIcon(Icons.link),
              _socialIcon(Icons.video_library),
            ],
          ),
          const SizedBox(height: 32),
          const Text('© 2024 RiverGuard. Built with Excellence.',
              style: TextStyle(color: Color(0xFF475569), fontSize: 13)),
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }

  Widget _navButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, route),
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF334155),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 20),
        ),
        child: Text(title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              letterSpacing: 0.2,
            )),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w900,
                color: Color(0xFF003D7C))),
        const SizedBox(height: 8),
        Text(label.toUpperCase(),
            style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w800,
                letterSpacing: 1)),
      ],
    );
  }
}

class PositionImage extends StatelessWidget {
  final double? top, bottom, left, right;
  const PositionImage({this.top, this.bottom, this.left, this.right, super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, bottom: bottom, left: left, right: right,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: const Color(0xFFFBB03B),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white, width: 8),
        ),
        child: const Center(child: Icon(Icons.engineering, size: 60, color: Colors.white)),
      ),
    );
  }
}
