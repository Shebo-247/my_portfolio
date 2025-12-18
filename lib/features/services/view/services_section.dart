import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';
import 'package:my_portfolio/features/services/view_model/services_view_model.dart';

class ServicesSection extends ConsumerWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final servicesState = ref.watch(servicesViewModelProvider);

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
          child: Column(
            children: [
              const SectionTitle(
                title: 'What I do?',
                subtitle: 'Services I offer to help bring your ideas to life',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing64),
              servicesState.when(
                data: (services) => ResponsiveBuilder(
                  mobile: (context, constraints) => _buildMobileList(services),
                  tablet: (context, constraints) => _buildTabletGrid(services),
                  desktop: (context, constraints) =>
                      _buildDesktopGrid(services),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopGrid(List services) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: services
          .map((service) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacing12),
                  child: _buildServiceCard(service),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildTabletGrid(List services) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppConstants.spacing24,
        mainAxisSpacing: AppConstants.spacing24,
        childAspectRatio: 0.9,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) => _buildServiceCard(services[index]),
    );
  }

  Widget _buildMobileList(List services) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppConstants.spacing24),
      itemBuilder: (context, index) => _buildServiceCard(services[index]),
    );
  }

  Widget _buildServiceCard(dynamic service) {
    return CustomCard(
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.purpleGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            child: Icon(
              _getIconData(service.icon),
              size: 35,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppConstants.spacing20),
          Builder(
            builder: (context) => Text(
              service.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: AppConstants.spacing12),
          Builder(
            builder: (context) => Text(
              service.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: AppConstants.spacing20),
          ...service.features.map<Widget>((feature) => Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.spacing8),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: AppConstants.spacing8),
                    Expanded(
                      child: Builder(
                        builder: (context) => Text(
                          feature,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'phone_iphone':
        return Icons.phone_iphone;
      case 'web':
        return Icons.web;
      case 'palette':
        return Icons.palette;
      default:
        return Icons.star;
    }
  }
}
