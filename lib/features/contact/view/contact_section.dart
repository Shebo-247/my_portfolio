import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';
import 'package:my_portfolio/core/widgets/common_widgets.dart';
import 'package:my_portfolio/features/contact/view_model/contact_view_model.dart';

class ContactSection extends ConsumerWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactState = ref.watch(contactViewModelProvider);
    final contactViewModel = ref.read(contactViewModelProvider.notifier);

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
                title: 'Let\'s work together!',
                subtitle: 'Get in touch and let\'s create something amazing',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.spacing64),
              ResponsiveBuilder(
                mobile: (context, constraints) => _buildMobileLayout(
                  context,
                  contactState,
                  contactViewModel,
                ),
                desktop: (context, constraints) => _buildDesktopLayout(
                  context,
                  contactState,
                  contactViewModel,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    dynamic contactState,
    dynamic contactViewModel,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _buildContactForm(context, contactState, contactViewModel),
        ),
        const SizedBox(width: AppConstants.spacing64),
        Expanded(
          flex: 2,
          child: _buildContactInfo(context),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    dynamic contactState,
    dynamic contactViewModel,
  ) {
    return Column(
      children: [
        _buildContactForm(context, contactState, contactViewModel),
        const SizedBox(height: AppConstants.spacing48),
        _buildContactInfo(context),
      ],
    );
  }

  Widget _buildContactForm(
    BuildContext context,
    dynamic contactState,
    dynamic contactViewModel,
  ) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Full Name',
              hintText: 'Enter your name',
            ),
            onChanged: contactViewModel.updateName,
          ),
          const SizedBox(height: AppConstants.spacing20),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'Enter your email',
            ),
            keyboardType: TextInputType.emailAddress,
            onChanged: contactViewModel.updateEmail,
          ),
          const SizedBox(height: AppConstants.spacing20),
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Message',
              hintText: 'Tell me about your project',
              alignLabelWithHint: true,
            ),
            maxLines: 5,
            onChanged: contactViewModel.updateMessage,
          ),
          if (contactState.errorMessage != null) ...[
            const SizedBox(height: AppConstants.spacing16),
            Text(
              contactState.errorMessage!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ],
          const SizedBox(height: AppConstants.spacing24),
          if (contactState.isSubmitted)
            Container(
              padding: const EdgeInsets.all(AppConstants.spacing16),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success),
                  const SizedBox(width: AppConstants.spacing12),
                  Expanded(
                    child: Text(
                      'Thank you! I\'ll get back to you soon.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.success,
                          ),
                    ),
                  ),
                ],
              ),
            )
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: contactState.isSubmitting
                    ? null
                    : contactViewModel.submitForm,
                child: contactState.isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Send Message'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Information',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppConstants.spacing24),
        _buildInfoItem(
          context,
          Icons.email_outlined,
          'Email',
          'shouaib@example.com',
        ),
        const SizedBox(height: AppConstants.spacing20),
        _buildInfoItem(
          context,
          Icons.phone_outlined,
          'Phone',
          '+1 (555) 123-4567',
        ),
        const SizedBox(height: AppConstants.spacing20),
        _buildInfoItem(
          context,
          Icons.location_on_outlined,
          'Location',
          'San Francisco, CA',
        ),
        const SizedBox(height: AppConstants.spacing32),
        Text(
          'Follow Me',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppConstants.spacing16),
        Row(
          children: [
            _buildSocialIcon(Icons.link, () {}),
            const SizedBox(width: AppConstants.spacing12),
            _buildSocialIcon(Icons.link, () {}),
            const SizedBox(width: AppConstants.spacing12),
            _buildSocialIcon(Icons.link, () {}),
            const SizedBox(width: AppConstants.spacing12),
            _buildSocialIcon(Icons.link, () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(AppConstants.spacing12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          child: Icon(icon, color: AppColors.primary, size: 24),
        ),
        const SizedBox(width: AppConstants.spacing16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: AppConstants.spacing4),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacing12),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
