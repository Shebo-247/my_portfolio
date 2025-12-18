import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';
import 'package:my_portfolio/features/work_process/view_model/work_process_view_model.dart';

class WorkProcessSection extends ConsumerWidget {
  const WorkProcessSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workProcessState = ref.watch(workProcessViewModelProvider);

    return Container(
      color: AppColors.background,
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
                title: 'Work Process',
                subtitle: 'How I bring your ideas to life',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing64),
              workProcessState.when(
                data: (processes) => ResponsiveBuilder(
                  mobile: (context, constraints) => _buildMobileGrid(processes),
                  tablet: (context, constraints) => _buildTabletGrid(processes),
                  desktop: (context, constraints) =>
                      _buildDesktopGrid(processes),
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

  Widget _buildDesktopGrid(List processes) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppConstants.spacing32,
        mainAxisSpacing: AppConstants.spacing32,
        childAspectRatio: 1.3,
      ),
      itemCount: processes.length,
      itemBuilder: (context, index) =>
          _buildProcessCard(context, processes[index]),
    );
  }

  Widget _buildTabletGrid(List processes) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppConstants.spacing24,
        mainAxisSpacing: AppConstants.spacing24,
        childAspectRatio: 1.2,
      ),
      itemCount: processes.length,
      itemBuilder: (context, index) =>
          _buildProcessCard(context, processes[index]),
    );
  }

  Widget _buildMobileGrid(List processes) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: processes.length,
      separatorBuilder: (context, index) =>
          const SizedBox(height: AppConstants.spacing24),
      itemBuilder: (context, index) =>
          _buildProcessCard(context, processes[index]),
    );
  }

  Widget _buildProcessCard(BuildContext context, dynamic process) {
    final gradients = [
      AppColors.purpleGradient,
      AppColors.pinkGradient,
      AppColors.greenGradient,
      AppColors.blueGradient,
    ];

    final gradient = gradients[(process.step - 1) % gradients.length];

    return GradientContainer(
      colors: gradient,
      borderRadius: AppConstants.radiusLarge,
      child: CustomCard(
        color: Colors.transparent,
        boxShadow: [],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              ),
              child: Icon(
                _getIconData(process.icon),
                size: 30,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppConstants.spacing20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacing12,
                    vertical: AppConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusFull),
                  ),
                  child: Text(
                    'Step ${process.step}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacing12),
            Text(
              process.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppConstants.spacing12),
            Text(
              process.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'search':
        return Icons.search;
      case 'brush':
        return Icons.brush;
      case 'code':
        return Icons.code;
      case 'rocket_launch':
        return Icons.rocket_launch;
      default:
        return Icons.circle;
    }
  }
}
