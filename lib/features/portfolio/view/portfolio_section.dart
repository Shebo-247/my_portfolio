import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';
import 'package:my_portfolio/features/portfolio/view_model/portfolio_view_model.dart';

class PortfolioSection extends ConsumerWidget {
  const PortfolioSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final portfolioState = ref.watch(portfolioViewModelProvider);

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
                title: 'Portfolio',
                subtitle: 'Check out my latest work',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing64),
              portfolioState.when(
                data: (items) => ResponsiveBuilder(
                  mobile: (context, constraints) => _buildGrid(items, 1),
                  tablet: (context, constraints) => _buildGrid(items, 2),
                  desktop: (context, constraints) => _buildGrid(items, 3),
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

  Widget _buildGrid(List items, int crossAxisCount) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: AppConstants.spacing24,
        mainAxisSpacing: AppConstants.spacing24,
        childAspectRatio: 0.85,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildPortfolioCard(items[index]),
    );
  }

  Widget _buildPortfolioCard(dynamic item) {
    return CustomCard(
      padding: EdgeInsets.zero,
      onTap: () {
        // Navigate to portfolio detail
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(AppConstants.radiusLarge),
              topRight: Radius.circular(AppConstants.radiusLarge),
            ),
            child: Image.network(
              item.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  color: AppColors.primary.withOpacity(0.1),
                  child: const Icon(Icons.image,
                      size: 60, color: AppColors.primary),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppConstants.spacing20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacing12,
                    vertical: AppConstants.spacing4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusFull),
                  ),
                  child: Builder(
                    builder: (context) => Text(
                      item.category,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                Builder(
                  builder: (context) => Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing16),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    text: 'Case Study',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
