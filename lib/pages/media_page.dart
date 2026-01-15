import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class MediaPage extends StatelessWidget {
  const MediaPage({super.key});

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
                            hintText: 'Search media...',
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

            // 2. Photo Gallery Section
            _buildGallerySection(context, isMobile),

            // 3. Video Showcase (Dark Section)
            _buildVideoSection(context, isMobile),

            // 4. News Section
            _buildNewsSection(context, isMobile),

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
          image: const NetworkImage('https://images.unsplash.com/photo-1551288049-bbbda3e66481?auto=format&fit=crop&q=80'), // Media/Tech background
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(const Color(0xFF0F172A).withOpacity(0.7), BlendMode.multiply),
        ),
      ),
      child: Column(
        children: [
          const Text(
            'GALLERY & NEWS',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, letterSpacing: 4, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'Media Archive',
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
                'Documenting our milestones, technical breakthroughs, and achievements in underwater robotics.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 18, height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGallerySection(BuildContext context, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 100, horizontal: isMobile ? 20 : 100),
      child: Column(
        children: [
          const Text(
            'VISUAL JOURNEY',
            style: TextStyle(color: Color(0xFF003D7C), fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'Photo Gallery',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 64),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 3,
              crossAxisSpacing: 30,
              mainAxisSpacing: 30,
              childAspectRatio: 1.4,
            ),
            itemCount: 6,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFF0F172A).withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const Center(child: Icon(Icons.image_outlined, size: 48, color: Colors.grey)),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                            ),
                          ),
                          child: Text(
                            'Project Milestone ${index + 1}',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVideoSection(BuildContext context, bool isMobile) {
    return Container(
      color: const Color(0xFF0F172A),
      padding: EdgeInsets.symmetric(vertical: 120, horizontal: isMobile ? 20 : 100),
      width: double.infinity,
      child: Column(
        children: [
          const Text(
            'CINEMATIC',
            style: TextStyle(color: Color(0xFFFBB03B), fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 16),
          const Text(
            'Featured Videos',
            style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 64),
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: List.generate(2, (index) => 
              Container(
                width: 550,
                height: 350,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: Colors.white10),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 40, offset: const Offset(0, 20))
                  ],
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(Icons.play_circle_fill, size: 100, color: Color(0xFFFBB03B)),
                    ),
                    Positioned(
                      bottom: 40,
                      left: 40,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            index == 0 ? 'RiverGuard Highlights' : 'Technical Reveal: RiverGuard v4.0',
                            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          const Text('Official Team Presentation', style: TextStyle(color: Colors.white60)),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsSection(BuildContext context, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 120, horizontal: isMobile ? 20 : 100),
      child: Column(
        children: [
          const Text(
            'PRESS COVERAGE',
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w800, letterSpacing: 2, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Text(
            'In The News',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w900, color: const Color(0xFF0F172A)),
          ),
          const SizedBox(height: 80),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            separatorBuilder: (context, index) => const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Divider(color: Color(0xFFF1F5F9), thickness: 2),
            ),
            itemBuilder: (context, index) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: isMobile ? 80 : 180,
                    height: isMobile ? 80 : 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.newspaper_outlined, color: Color(0xFF003D7C), size: 40),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'RiverGuard Team Shines in ${2026 - index}',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'A brief description of the news article or press release highlighting the team\'s achievements and participation in environmental events. We represent the innovation and pride of our nation on the global stage.',
                          style: TextStyle(color: Color(0xFF64748B), fontSize: 16, height: 1.6),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF003D7C),
                            elevation: 0,
                            side: const BorderSide(color: Color(0xFF003D7C)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Read Full Article →'),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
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
