import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class TeamPage extends StatelessWidget {
  const TeamPage({super.key});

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
                            hintText: 'Search members...',
                            hintStyle: TextStyle(fontSize: 14, color: Colors.grey[600]),
                            prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey[600]),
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
            // 1. Premium Page Header
            _buildPageHeader(context, isMobile),

            // 2. Faculty Advisors Section
            _buildAdvisorsSection(context, isMobile),

            // 3. Team Leads Section
            _buildTeamSection(context, 'EXECUTIVE BOARD', leads, isMobile, isDark: true),

            // 4. Software Sub-team
            _buildTeamSection(context, 'SOFTWARE SUB-TEAM', softwareMembers, isMobile),

            // 5. Mechanical Sub-team
            _buildTeamSection(context, 'MECHANICAL SUB-TEAM', mechanicalMembers, isMobile, isDark: true),

            // 6. Electrical Sub-team
            _buildTeamSection(context, 'ELECTRICAL SUB-TEAM', electricalMembers, isMobile),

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
          image: const NetworkImage('https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&q=80'), // Professional team/collab feel
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(const Color(0xFF0F172A).withOpacity(0.8), BlendMode.multiply),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'MEET THE TEAM',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, letterSpacing: 4, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'The Minds Behind RiverGuard',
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
                'A multi-disciplinary group of innovators, engineers, and researchers dedicated to advancing sub-aquatic technology.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvisorsSection(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      child: Column(
        children: [
          const Text(
            'ACADEMIC GUIDANCE',
            style: TextStyle(color: Color(0xFF003D7C), fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'Faculty Advisors',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 64),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _memberCard('Mr.sudiptio chaki', 'Lead Advisor', 'Assistant Professor, CSE', isAdvisor: true),
              _memberCard('Md.Shakil Hossain', 'Co-Advisor', 'Lecturer, CSE', isAdvisor: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTeamSection(BuildContext context, String title, List<Map<String, String>> members, bool isMobile, {bool isDark = false}) {
    return Container(
      color: isDark ? const Color(0xFFF8FAFC) : Colors.white,
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      width: double.infinity,
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(letterSpacing: 2, fontWeight: FontWeight.w800, color: Colors.grey, fontSize: 14)
          ),
          const SizedBox(height: 64),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: members.map((m) => _memberCard(m['name']!, m['role']!, m['subRole'] ?? '')).toList(),
          ),
        ],
      ),
    );
  }

  Widget _memberCard(String name, String role, String subRole, {bool isAdvisor = false}) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(color: const Color(0xFF0F172A).withOpacity(0.03), blurRadius: 40, offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isAdvisor ? const Color(0xFFFBB03B) : const Color(0xFF003D7C).withOpacity(0.1), width: 2),
            ),
            child: CircleAvatar(
              radius: 60,
              backgroundColor: const Color(0xFFF1F5F9),
              child: Icon(Icons.person_outline, size: 60, color: isAdvisor ? const Color(0xFFFBB03B) : const Color(0xFF003D7C)),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))
          ),
          const SizedBox(height: 8),
          Text(
            role.toUpperCase(),
            style: const TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1)
          ),
          if (subRole.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              subRole,
              style: const TextStyle(color: Color(0xFF64748B), fontSize: 13, height: 1.5),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _socialIcon(Icons.link),
              const SizedBox(width: 12),
              _socialIcon(Icons.email_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16, color: const Color(0xFF64748B)),
    );
  }

  Widget _buildFooter(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFF0F172A),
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

const leads = [
  {'name': 'Kamrul Islam', 'role': 'Team Leader'},
  {'name': 'Shakawath Hossain', 'role': 'Deputy Team Leader'},
];

const softwareMembers = [
  {'name': 'Sabbir hossen', 'role': 'Sub-team Lead'},
  {'name': 'Sabbir hossen', 'role': 'Senior Developer'},
  {'name': 'Sabbir hossen', 'role': 'AI Researcher'},
];

const mechanicalMembers = [
  {'name': 'Asif Alamin', 'role': 'Sub-team Lead'},
  {'name': 'Asif Alamin', 'role': 'Structural Engineer'},
  {'name': 'Member 6', 'role': 'Hydrodynamics Expert'},
];

const electricalMembers = [
  {'name': 'Md.shakil', 'role': 'Sub-team Lead'},
  {'name': 'Md.shakil', 'role': 'Circuit Designer'},
  {'name': 'Member 9', 'role': 'Power Systems Lead'},
];
