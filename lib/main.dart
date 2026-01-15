import 'package:flutter/material.dart';
import 'theme.dart';
import 'pages/home_page.dart';
import 'pages/about_us_page.dart';
import 'pages/auv_overview_page.dart';
import 'pages/team_page.dart';
import 'pages/sponsors_page.dart';
import 'pages/media_page.dart';
import 'pages/contact_us_page.dart';

void main() {
  runApp(const DuburiApp());
}

class DuburiApp extends StatelessWidget {
  const DuburiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BRACU Duburi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/about': (context) => const AboutUsPage(),
        '/auv': (context) => const AuvOverviewPage(),
        '/team': (context) => const TeamPage(),
        '/sponsors': (context) => const SponsorsPage(),
        '/media': (context) => const MediaPage(),
        '/contact': (context) => const ContactUsPage(),
      },
    );
  }
}
