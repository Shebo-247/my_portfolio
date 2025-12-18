import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';
import 'package:my_portfolio/features/testimonials/view_model/testimonials_view_model.dart';

class TestimonialsSection extends ConsumerWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final testimonialsState = ref.watch(testimonialsViewModelProvider);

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
                title: 'Testimonials',
                subtitle: 'What clients say about my work',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing64),
              testimonialsState.when(
                data: (testimonials) => testimonials.isNotEmpty
                    ? _buildTestimonialCard(context, testimonials[0])
                    : const SizedBox(),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTestimonialCard(BuildContext context, dynamic testimonial) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: CustomCard(
          padding: EdgeInsets.all(
            context.isMobile ? AppConstants.spacing32 : AppConstants.spacing48,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
          child: Column(
            children: [
              const Icon(
                Icons.format_quote,
                size: 48,
                color: AppColors.primary,
              ),
              const SizedBox(height: AppConstants.spacing24),
              Text(
                testimonial.message,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 18,
                      height: 1.8,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < testimonial.rating ? Icons.star : Icons.star_border,
                    color: AppColors.warning,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spacing24),
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(testimonial.avatarUrl),
                onBackgroundImageError: (exception, stackTrace) {},
                child: testimonial.avatarUrl.isEmpty
                    ? const Icon(Icons.person, size: 40)
                    : null,
              ),
              const SizedBox(height: AppConstants.spacing16),
              Text(
                testimonial.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: AppConstants.spacing4),
              Text(
                '${testimonial.role} at ${testimonial.company}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textLight,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
