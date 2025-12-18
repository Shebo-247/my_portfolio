import 'package:flutter/material.dart';
import 'package:my_portfolio/features/about/view/about_section.dart';
import 'package:my_portfolio/features/blog/view/blog_section.dart';
import 'package:my_portfolio/features/contact/view/contact_section.dart';
import 'package:my_portfolio/features/portfolio/view/portfolio_section.dart';
import 'package:my_portfolio/features/services/view/services_section.dart';
import 'package:my_portfolio/features/testimonials/view/testimonials_section.dart';
import 'package:my_portfolio/features/work_process/view/work_process_section.dart';
import 'package:my_portfolio/core/widgets/footer.dart';
import 'package:my_portfolio/core/widgets/app_header.dart';
import 'widgets/hero_section.dart';
import 'widgets/clients_section.dart';
import 'widgets/cta_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: const [
                  HeroSection(),
                  AboutSection(),
                  WorkProcessSection(),
                  PortfolioSection(),
                  CallToActionSection(),
                  BlogSection(),
                  ServicesSection(),
                  ClientsSection(),
                  TestimonialsSection(),
                  ContactSection(),
                  Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
