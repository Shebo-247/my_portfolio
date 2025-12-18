import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: (context, constraints) => _buildMobileLayout(context),
      tablet: (context, constraints) => _buildTabletLayout(context),
      desktop: (context, constraints) => _buildDesktopLayout(context),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return GradientContainer(
      colors: AppColors.purpleGradient,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacing64,
        vertical: AppConstants.spacing100,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: _buildContent(context),
              ),
              const SizedBox(width: AppConstants.spacing64),
              Expanded(
                flex: 2,
                child: _buildImage(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return GradientContainer(
      colors: AppColors.purpleGradient,
      padding: const EdgeInsets.all(AppConstants.spacing48),
      child: Column(
        children: [
          _buildContent(context),
          const SizedBox(height: AppConstants.spacing48),
          _buildImage(context, maxWidth: 400),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return GradientContainer(
      colors: AppColors.purpleGradient,
      padding: const EdgeInsets.all(AppConstants.spacing24),
      child: Column(
        children: [
          _buildContent(context),
          const SizedBox(height: AppConstants.spacing32),
          _buildImage(context, maxWidth: 300),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final isMobile = context.isMobile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Hello, I\'m',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: AppConstants.spacing8),
        Text(
          'Shouaib Mohamed',
          style: isMobile
              ? Theme.of(context).textTheme.displaySmall
              : Theme.of(context).textTheme.displayLarge,
        ),
        const SizedBox(height: AppConstants.spacing16),
        Text(
          'I\'m a passionate Flutter developer specializing in creating beautiful, '
          'performant mobile and web applications. With expertise in modern design '
          'principles and clean code architecture, I bring ideas to life.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: AppConstants.spacing32),
        Wrap(
          spacing: AppConstants.spacing16,
          runSpacing: AppConstants.spacing16,
          children: [
            PrimaryButton(
              text: 'Hire Me',
              onPressed: () {},
              icon: Icons.work_outline,
            ),
            PrimaryButton(
              text: 'Download CV',
              onPressed: () {},
              isOutlined: true,
              icon: Icons.download_outlined,
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacing48),
        _buildStats(context),
      ],
    );
  }

  Widget _buildStats(BuildContext context) {
    return CustomCard(
      padding: const EdgeInsets.all(AppConstants.spacing24),
      child: context.isMobile
          ? Column(
              children: [
                const StatCard(value: '5+', label: 'Years Experience'),
                const SizedBox(height: AppConstants.spacing24),
                const StatCard(value: '100+', label: 'Projects Completed'),
                const SizedBox(height: AppConstants.spacing24),
                const StatCard(value: '15+', label: 'Awards Won'),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                StatCard(value: '5+', label: 'Years Experience'),
                StatCard(value: '100+', label: 'Projects Completed'),
                StatCard(value: '15+', label: 'Awards Won'),
              ],
            ),
    );
  }

  Widget _buildImage(BuildContext context, {double? maxWidth}) {
    return Container(
      constraints: maxWidth != null ? BoxConstraints(maxWidth: maxWidth) : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        child: Image.network(
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 500,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              ),
              child: const Center(
                child: Icon(Icons.person, size: 100, color: AppColors.primary),
              ),
            );
          },
        ),
      ),
    );
  }
}
