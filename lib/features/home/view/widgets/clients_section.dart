import 'package:flutter/material.dart';
import 'package:my_portfolio/core/theme/app_colors.dart';
import 'package:my_portfolio/core/utils/constants.dart';
import 'package:my_portfolio/core/utils/responsive.dart';

class ClientsSection extends StatelessWidget {
  const ClientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final clients = [
      {
        'name': 'Google',
        'logo':
            'https://www.google.com/images/branding/googlelogo/2x/googlelogo_color_92x30dp.png'
      },
      {
        'name': 'Microsoft',
        'logo':
            'https://img-prod-cms-rt-microsoft-com.akamaized.net/cms/api/am/imageFileData/RE1Mu3b?ver=5c31'
      },
      {
        'name': 'LinkedIn',
        'logo':
            'https://content.linkedin.com/content/dam/me/business/en-us/amp/brand-site/v2/bg/LI-Logo.svg.original.svg'
      },
      {
        'name': 'Shopify',
        'logo':
            'https://cdn.shopify.com/shopifycloud/brochure/assets/brand-assets/shopify-logo-primary-logo-456baa801ee66a0a435671082365958316831c9960c480451dd0330bcdae304f.svg'
      },
      {
        'name': 'Spotify',
        'logo':
            'https://storage.googleapis.com/pr-newsroom-wp/1/2018/11/Spotify_Logo_RGB_Green.png'
      },
      {
        'name': 'Airbnb',
        'logo':
            'https://upload.wikimedia.org/wikipedia/commons/6/69/Airbnb_Logo_B%C3%A9lo.svg'
      },
    ];

    return Container(
      color: AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal:
            context.isMobile ? AppConstants.spacing24 : AppConstants.spacing64,
        vertical:
            context.isMobile ? AppConstants.spacing48 : AppConstants.spacing64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(
            children: [
              Text(
                'Trusted by',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textLight,
                    ),
              ),
              const SizedBox(height: AppConstants.spacing32),
              context.isMobile
                  ? _buildMobileGrid(clients)
                  : _buildDesktopRow(clients),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopRow(List<Map<String, String>> clients) {
    return Wrap(
      spacing: AppConstants.spacing48,
      runSpacing: AppConstants.spacing24,
      alignment: WrapAlignment.center,
      children: clients.map((client) => _buildClientLogo(client)).toList(),
    );
  }

  Widget _buildMobileGrid(List<Map<String, String>> clients) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppConstants.spacing24,
        mainAxisSpacing: AppConstants.spacing24,
        childAspectRatio: 2,
      ),
      itemCount: clients.length,
      itemBuilder: (context, index) => _buildClientLogo(clients[index]),
    );
  }

  Widget _buildClientLogo(Map<String, String> client) {
    return Container(
      width: 140,
      height: 60,
      padding: const EdgeInsets.all(AppConstants.spacing12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppColors.border),
      ),
      child: Image.network(
        client['logo']!,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Text(
              client['name']!,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
          );
        },
      ),
    );
  }
}
