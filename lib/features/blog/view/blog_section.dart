import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';
import 'package:my_portfolio/features/blog/view_model/blog_view_model.dart';
import 'package:intl/intl.dart';

class BlogSection extends ConsumerWidget {
  const BlogSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blogState = ref.watch(blogViewModelProvider);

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
                title: 'Blog',
                subtitle: 'Latest articles and insights',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing64),
              blogState.when(
                data: (posts) => context.isMobile
                    ? _buildMobileList(posts)
                    : _buildDesktopGrid(posts),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopGrid(List posts) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: AppConstants.spacing24,
        mainAxisSpacing: AppConstants.spacing24,
        childAspectRatio: 0.75,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) => _buildBlogCard(posts[index]),
    );
  }

  Widget _buildMobileList(List posts) {
    return SizedBox(
      height: 400,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: posts.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppConstants.spacing16),
        itemBuilder: (context, index) => SizedBox(
          width: 280,
          child: _buildBlogCard(posts[index]),
        ),
      ),
    );
  }

  Widget _buildBlogCard(dynamic post) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return CustomCard(
      padding: EdgeInsets.zero,
      onTap: () {
        // Navigate to blog detail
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
              post.imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: AppColors.primary.withOpacity(0.1),
                  child: const Icon(Icons.article,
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
                Row(
                  children: [
                    Builder(
                      builder: (context) => Text(
                        dateFormat.format(post.publishedDate),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.textLight,
                            ),
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacing8),
                    const Text('•'),
                    const SizedBox(width: AppConstants.spacing8),
                    Builder(
                      builder: (context) => Text(
                        '${post.readTime} min read',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.textLight,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spacing12),
                Builder(
                  builder: (context) => Text(
                    post.title,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing8),
                Builder(
                  builder: (context) => Text(
                    post.excerpt,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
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
