import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkNavy,
      padding: EdgeInsets.symmetric(
        horizontal:
            context.isMobile ? AppConstants.spacing24 : AppConstants.spacing64,
        vertical:
            context.isMobile ? AppConstants.spacing40 : AppConstants.spacing48,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(
            children: [
              if (!context.isMobile) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLogo(context),
                    _buildNavLinks(context),
                  ],
                ),
              ] else ...[
                _buildLogo(context),
                const SizedBox(height: AppConstants.spacing24),
                _buildNavLinks(context),
              ],
              const SizedBox(height: AppConstants.spacing32),
              Divider(color: Colors.white.withOpacity(0.1)),
              const SizedBox(height: AppConstants.spacing24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '© 2024 Shouaib Mohamed. All rights reserved.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white.withOpacity(0.7),
                          ),
                    ),
                  ),
                  if (!context.isMobile) _buildSocialLinks(),
                ],
              ),
              if (context.isMobile) ...[
                const SizedBox(height: AppConstants.spacing20),
                _buildSocialLinks(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          child: const Center(
            child: Text(
              'S',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.spacing12),
        Text(
          'Shouaib',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }

  Widget _buildNavLinks(BuildContext context) {
    final links = ['About', 'Projects', 'Blog', 'Contact'];

    return Wrap(
      spacing: AppConstants.spacing32,
      runSpacing: AppConstants.spacing16,
      children: links
          .map((link) => InkWell(
                onTap: () {},
                child: Text(
                  link,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildSocialLinks() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSocialIcon(Icons.link),
        const SizedBox(width: AppConstants.spacing12),
        _buildSocialIcon(Icons.link),
        const SizedBox(width: AppConstants.spacing12),
        _buildSocialIcon(Icons.link),
        const SizedBox(width: AppConstants.spacing12),
        _buildSocialIcon(Icons.link),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacing8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
