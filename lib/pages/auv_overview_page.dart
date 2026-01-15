import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class AuvOverviewPage extends StatelessWidget {
  const AuvOverviewPage({super.key});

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
            
            // 2. High-Tech Hero Section
            _buildAuvHero(context, isMobile),
            
            // 3. Technical Specs Section
            _buildTechSpecs(context, isMobile),
            
            // 4. System Architecture Section
            _buildSystemArchitecture(context, isMobile),
            
            // 5. Evolution Timeline Section
            _buildPreviousVersions(context, isMobile),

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
          image: const NetworkImage('https://images.unsplash.com/photo-1551048159-0e5e238f6d4d?auto=format&fit=crop&q=80'), // High-tech engineering
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(const Color(0xFF0F172A).withOpacity(0.7), BlendMode.multiply),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'TECHNOLOGY',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, letterSpacing: 4, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'AUV Overview',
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
                'Our vehicles are engineered to survive and perform in the most demanding underwater environments.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuvHero(BuildContext context, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      child: Column(
        children: [
          const Text(
            'OUR LATEST INNOVATION',
            style: TextStyle(color: Color(0xFF003D7C), fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'RiverGuard v4.0',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 60),
          Container(
            height: 600,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(color: const Color(0xFF003D7C).withOpacity(0.2), blurRadius: 40, offset: const Offset(0, 20))
              ],
            ),
            child: const Center(
              child: Icon(Icons.settings_input_component, size: 120, color: Colors.white24),
            ),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: const Text(
              'Our latest iteration, Duburi v4.0, is designed for high-performance autonomous tasks, featuring improved hydrodynamics, a modular internal structure, and state-of-the-art sensing capabilities.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: Color(0xFF64748B), height: 1.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechSpecs(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.symmetric(vertical: 100),
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'CAPABILITIES',
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'Technical Specifications',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 64),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: [
              _specCard('Sensors', 'DVL, IMU, Pressure Sensor, Stereo Cameras, Hydrophones', Icons.sensors),
              _specCard('Computing', 'NVIDIA Jetson Orin NX, Custom STM32 Carrier Board', Icons.memory),
              _specCard('Actuators', '8x T200 Thrusters, Custom 3-DOF Manipulator', Icons.vibration),
              _specCard('Power', '2x 14.8V 10Ah LiPo Batteries, Custom BMS', Icons.battery_charging_full),
            ],
          ),
        ],
      ),
    );
  }

  Widget _specCard(String title, String details, IconData icon) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: const Color(0xFF0F172A).withOpacity(0.03), blurRadius: 40, offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF003D7C).withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF003D7C), size: 32),
          ),
          const SizedBox(height: 24),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
          const SizedBox(height: 16),
          Text(details, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF64748B), height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildSystemArchitecture(BuildContext context, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 120, horizontal: isMobile ? 20 : 100),
      child: Column(
        children: [
          const Text(
            'CORE SYSTEMS',
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'System Architecture',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 80),
          Row(
            children: [
              if (!isMobile)
                Expanded(
                  child: Container(
                    height: 500,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: const Center(child: Icon(Icons.account_tree_outlined, size: 100, color: Color(0xFF003D7C))),
                  ),
                ),
              if (!isMobile) const SizedBox(width: 80),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _archItem('Software Stack', 'Built on ROS 2 Humble, utilizing OpenCV for high-speed vision processing and PyTorch for advanced neural networks.'),
                    _archItem('Navigation & Control', 'Advanced EKF-based SLAM and adaptive PID control for precise 6-DOF maneuvering and station keeping.'),
                    _archItem('Mechanical Design', 'Hard-anodized 6061 aluminum enclosure with acrylic end-caps, pressure rated for 50 meters depth.'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _archItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFFFBB03B), size: 24),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
            ],
          ),
          const SizedBox(height: 16),
          Text(description, style: const TextStyle(fontSize: 16, color: Color(0xFF64748B), height: 1.7)),
        ],
      ),
    );
  }

  Widget _buildPreviousVersions(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFF0F172A),
      padding: const EdgeInsets.symmetric(vertical: 120),
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'OUR LEGACY',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 16),
          const Text(
            'Vehicle Evolution',
            style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 80),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                children: [
                  _historyItem('v1.0', '2017', 'The Foundation'),
                  _historyItem('v2.0', '2019', 'International Debut'),
                  _historyItem('v3.0', '2021', 'Advanced Autonomy'),
                  _historyItem('v4.0', '2023', 'Cutting Edge'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyItem(String version, String year, String milestone) {
    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Text(version, style: const TextStyle(color: Color(0xFFFBB03B), fontSize: 32, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Text(year, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(milestone, style: const TextStyle(color: Colors.white60, fontSize: 14)),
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
