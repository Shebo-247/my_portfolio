import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';

class CallToActionSection extends StatelessWidget {
  const CallToActionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal:
            context.isMobile ? AppConstants.spacing24 : AppConstants.spacing64,
        vertical:
            context.isMobile ? AppConstants.spacing48 : AppConstants.spacing64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: GradientContainer(
            colors: const [
              Color(0xFF1E3A8A),
              Color(0xFF1E40AF),
            ],
            borderRadius: AppConstants.radiusLarge,
            padding: EdgeInsets.all(
              context.isMobile
                  ? AppConstants.spacing40
                  : AppConstants.spacing64,
            ),
            child: Column(
              children: [
                Text(
                  'Do you have Project Idea?',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.spacing16),
                Text(
                  'Let\'s discuss your project',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppConstants.spacing32),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacing40,
                      vertical: AppConstants.spacing20,
                    ),
                  ),
                  child: const Text('Get Started'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
