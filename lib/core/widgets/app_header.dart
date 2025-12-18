import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal:
            context.isMobile ? AppConstants.spacing24 : AppConstants.spacing64,
        vertical: AppConstants.spacing20,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLogo(context),
              if (context.isDesktop || context.isTablet)
                _buildDesktopNav(context)
              else
                _buildMobileMenuButton(context),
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
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primaryLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          child: const Center(
            child: Text(
              'S',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.spacing12),
        Text(
          'Shouaib',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
        ),
      ],
    );
  }

  Widget _buildDesktopNav(BuildContext context) {
    return Row(
      children: [
        _buildNavItem(context, 'Home', () {}),
        const SizedBox(width: AppConstants.spacing32),
        _buildNavItem(context, 'About', () {}),
        const SizedBox(width: AppConstants.spacing32),
        _buildNavItem(context, 'Process', () {}),
        const SizedBox(width: AppConstants.spacing32),
        _buildNavItem(context, 'Portfolio', () {}),
        const SizedBox(width: AppConstants.spacing32),
        _buildNavItem(context, 'Blog', () {}),
        const SizedBox(width: AppConstants.spacing32),
        _buildNavItem(context, 'Services', () {}),
        const SizedBox(width: AppConstants.spacing24),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spacing24,
              vertical: AppConstants.spacing12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
          ),
          child: const Text('Contact'),
        ),
      ],
    );
  }

  Widget _buildNavItem(BuildContext context, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }

  Widget _buildMobileMenuButton(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu),
      color: AppColors.textPrimary,
      onPressed: () {
        _showMobileMenu(context);
      },
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacing24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildMobileNavItem(context, 'Home', () {}),
              const SizedBox(height: AppConstants.spacing16),
              _buildMobileNavItem(context, 'About', () {}),
              const SizedBox(height: AppConstants.spacing16),
              _buildMobileNavItem(context, 'Process', () {}),
              const SizedBox(height: AppConstants.spacing16),
              _buildMobileNavItem(context, 'Portfolio', () {}),
              const SizedBox(height: AppConstants.spacing16),
              _buildMobileNavItem(context, 'Blog', () {}),
              const SizedBox(height: AppConstants.spacing16),
              _buildMobileNavItem(context, 'Services', () {}),
              const SizedBox(height: AppConstants.spacing24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      vertical: AppConstants.spacing16),
                ),
                child: const Text('Contact'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileNavItem(
      BuildContext context, String label, VoidCallback onTap) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing12),
        child: Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
              ),
        ),
      ),
    );
  }
}
