import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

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
            // 1. Premium Page Header
            _buildPageHeader(context, isMobile),
            
            // 2. Vision Section
            _buildVisionSection(context, isMobile),

            // 3. Project Mission Section
            _buildMissionSection(context, isMobile),

            // 4. SDG Targeted Section
            _buildSDGSection(context, isMobile),
            
            // 5. Narrative History Section
            _buildHistorySection(context, isMobile),

            // 6. Core Values Section
            _buildCoreValues(context, isMobile),
            
            // 7. Team Philosophy / CTA
            _buildTeamPhilosophy(context, isMobile),

            // Footer
            _buildFooter(context, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildPageHeader(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 80 : 140),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        image: DecorationImage(
          image: const NetworkImage('https://images.unsplash.com/photo-1551218808-94e220e084d2?auto=format&fit=crop&q=80'), 
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(const Color(0xFF0F172A).withOpacity(0.7), BlendMode.multiply),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'ABOUT US',
            style: TextStyle(
              color: Color(0xFFFBB03B),
              fontWeight: FontWeight.w800,
              letterSpacing: 4,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Engineering the Unseen',
            style: isMobile 
              ? Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w900)
              : Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Meet the minds and mission behind Bangladesh\'s premier underwater robotics team.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisionSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      color: Colors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF003D7C).withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.visibility_outlined, size: 40, color: Color(0xFF003D7C)),
          ),
          const SizedBox(height: 24),
          Text(
            'OUR VISION',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Text(
              'To create an intelligent, efficient, and eco-friendly robotic solution that protects river ecosystems and ensures clean and safe water for current and future generations.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: isMobile ? 24 : 32,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF0F172A),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      color: const Color(0xFFF8FAFC),
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'OUR MISSION',
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _missionItem(Icons.waves, 'River Navigation', 'Develop a river navigation robot capable of detecting and collecting floating waste.'),
              _missionItem(Icons.recycling, 'Waste Segregation', 'Support environment-friendly waste segregation and disposal.'),
              _missionItem(Icons.analytics_outlined, 'River Health Monitoring', 'Continuously monitor river health through sensors and data analytics.'),
              _missionItem(Icons.security, 'Safety First', 'Reduce human involvement in dangerous and polluted river areas.'),
              _missionItem(Icons.eco_outlined, 'Sustainability', 'Contribute towards cleaner water bodies and sustainable environmental management.'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _missionItem(IconData icon, String title, String description) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: const Color(0xFF0F172A).withOpacity(0.03), blurRadius: 40, offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFFBB03B), size: 32),
          const SizedBox(height: 20),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
          const SizedBox(height: 12),
          Text(description, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF64748B), height: 1.6, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildSDGSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      color: Colors.white,
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'SDG TARGETED',
            style: TextStyle(
              color: Color(0xFF003D7C),
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Supporting United Nations Sustainable Development Goals',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontWeight: FontWeight.w900,
              color: const Color(0xFF0F172A),
              fontSize: isMobile ? 28 : 36,
            ),
          ),
          const SizedBox(height: 64),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _sdgCard('SDG 6', 'Clean Water and Sanitation', 'Keeps water clean by removing waste & pollutants.', Icons.water_drop),
              _sdgCard('SDG 11', 'Sustainable Cities & Communities', 'Improves urban water bodies and community health.', Icons.location_city),
              _sdgCard('SDG 12', 'Responsible Consumption', 'Segregates and manages waste responsibly.', Icons.loop),
              _sdgCard('SDG 13', 'Climate Action', 'Helps reduce water pollution affecting climate.', Icons.public),
              _sdgCard('SDG 14', 'Life Below Water', 'Protects aquatic animals and river ecosystems.', Icons.set_meal),
              _sdgCard('SDG 15', 'Life on Land', 'Prevents waste leakage into land and food chain.', Icons.forest),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sdgCard(String sdg, String title, String description, IconData icon) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF003D7C).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: const Color(0xFF003D7C), size: 24),
              ),
              const SizedBox(width: 16),
              Text(
                sdg,
                style: const TextStyle(
                  color: Color(0xFF003D7C),
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFF0F172A),
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistorySection(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFFF8FAFC),
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      child: Column(
        children: [
          const Text(
            'OUR HISTORY',
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'Founded in 2026',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: const Text(
              'Since our inception in 2017, we have consistently pushed the boundaries of what is possible in underwater robotics within Bangladesh. What started as a small student initiative at BRAC University has now evolved into a multi-disciplinary powerhouse of over 50 members. We don\'t just build robots; we build a legacy of excellence that represents our nation on the international stage.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Color(0xFF475569), height: 1.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoreValues(BuildContext context, bool isMobile) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 20),
      child: Column(
        children: [
          Text(
            'CORE VALUES', 
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A))
          ),
          const SizedBox(height: 64),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _valueItem('Innovation', Icons.lightbulb_outline, 'Challenging the status quo through technical creativity.'),
              _valueItem('Teamwork', Icons.groups_outlined, 'Collaborating across disciplines to achieve common goals.'),
              _valueItem('Excellence', Icons.stars_outlined, 'Maintaining the highest standards in engineering and design.'),
              _valueItem('Resilience', Icons.security_outlined, 'Overcoming challenges with persistence and adaptability.'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _valueItem(String title, IconData icon, String description) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 48, color: const Color(0xFFFBB03B)),
          const SizedBox(height: 24),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
          const SizedBox(height: 12),
          Text(
            description, 
            textAlign: TextAlign.center, 
            style: const TextStyle(color: Color(0xFF64748B), height: 1.5, fontSize: 14)
          ),
        ],
      ),
    );
  }

  Widget _buildTeamPhilosophy(BuildContext context, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 20),
      decoration: const BoxDecoration(color: Color(0xFF0F172A)),
      child: Column(
        children: [
          const Text(
            'JOIN THE MOVEMENT',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 24),
          const Text(
            'Built by Students, for the Future.',
            style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushReplacementNamed(context, '/contact'),
            icon: const Icon(Icons.mail_outline),
            label: const Text('Contact Us for Collaboration', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFBB03B),
              foregroundColor: const Color(0xFF0F172A),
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
      color: const Color(0xFF011C38),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
      width: double.infinity,
      child: Column(
        children: [
          const Text('RiverGuard',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4)),
          const SizedBox(height: 32),
          const Text('© 2024 RiverGuard. Built with Excellence.',
              style: TextStyle(color: Colors.white38, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _navButton(BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TextButton(
        onPressed: () => Navigator.pushReplacementNamed(context, route),
        style: TextButton.styleFrom(foregroundColor: const Color(0xFF1E293B)),
        child: Text(title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            )),
      ),
    );
  }
}
