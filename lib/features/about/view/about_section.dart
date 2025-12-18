import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal:
            context.isMobile ? AppConstants.spacing24 : AppConstants.spacing64,
        vertical:
            context.isMobile ? AppConstants.spacing64 : AppConstants.spacing100,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ResponsiveBuilder(
            mobile: (context, constraints) => _buildMobileLayout(context),
            desktop: (context, constraints) => _buildDesktopLayout(context),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: _buildImage(context),
        ),
        const SizedBox(width: AppConstants.spacing64),
        Expanded(
          flex: 3,
          child: _buildContent(context),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildImage(context),
        const SizedBox(height: AppConstants.spacing32),
        _buildContent(context),
      ],
    );
  }

  Widget _buildImage(BuildContext context) {
    return GradientContainer(
      colors: AppColors.pinkGradient,
      borderRadius: AppConstants.radiusLarge,
      padding: const EdgeInsets.all(AppConstants.spacing32),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Image.network(
          'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400',
          height: 300,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 300,
              color: AppColors.primary.withOpacity(0.1),
              child:
                  const Icon(Icons.person, size: 80, color: AppColors.primary),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'About Me',
          subtitle: 'Get to know me better',
        ),
        const SizedBox(height: AppConstants.spacing24),
        Text(
          'I am a professional Flutter developer with a passion for creating '
          'exceptional digital experiences. My journey in software development '
          'started 5 years ago, and I\'ve been dedicated to mastering the art '
          'of mobile and web development ever since.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: AppConstants.spacing24),
        _buildSkillsList(context),
        const SizedBox(height: AppConstants.spacing32),
        Wrap(
          spacing: AppConstants.spacing16,
          runSpacing: AppConstants.spacing16,
          children: [
            PrimaryButton(
              text: 'View Portfolio',
              onPressed: () {},
            ),
            PrimaryButton(
              text: 'Contact Me',
              onPressed: () {},
              isOutlined: true,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkillsList(BuildContext context) {
    final skills = [
      'Flutter & Dart',
      'State Management (Riverpod, Provider)',
      'RESTful APIs & Firebase',
      'UI/UX Design',
      'Responsive Design',
      'Clean Architecture',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills & Expertise:',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppConstants.spacing16),
        ...skills.map((skill) => Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spacing8),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: AppConstants.spacing12),
                  Text(
                    skill,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            )),
      ],
    );
  }
}
