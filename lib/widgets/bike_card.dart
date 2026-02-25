import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/bike_model.dart';

class BikeCard extends StatelessWidget {
  final BikeModel bike;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final bool isFavorite;

  const BikeCard({
    super.key,
    required this.bike,
    required this.onTap,
    required this.onFavoriteTap,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.divider, width: 0.8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CardImageSection(
              bike: bike,
              isFavorite: isFavorite,
              onFavoriteTap: onFavoriteTap,
            ),
            _CardInfoSection(bike: bike),
          ],
        ),
      ),
    );
  }
}

class _CardImageSection extends StatelessWidget {
  final BikeModel bike;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _CardImageSection({
    required this.bike,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: SizedBox(
            height: 130,
            width: double.infinity,
            child: Hero(
              tag: 'bike_${bike.id}',
              child: Image.asset(
                bike.imageAsset,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stack) =>
                    const _BikeImagePlaceholder(),
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: onFavoriteTap,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.background.withValues(alpha: 0.8),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite
                    ? AppColors.favoriteRed
                    : AppColors.textSecondary,
                size: 16,
              ),
            ),
          ),
        ),
        if (bike.isOnSale)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accentBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '-${bike.salePercent}%',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _CardInfoSection extends StatelessWidget {
  final BikeModel bike;

  const _CardInfoSection({required this.bike});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            bike.type == 'helmet' ? 'Road Helmet' : 'Road Bike',
            style: AppTextStyles.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            bike.name,
            style: AppTextStyles.headlineSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            '\$ ${bike.price.toStringAsFixed(0)}',
            style: AppTextStyles.priceStyle.copyWith(fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _BikeImagePlaceholder extends StatelessWidget {
  const _BikeImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceLight,
      child: const Center(
        child: Icon(
          Icons.directions_bike_rounded,
          size: 48,
          color: AppColors.accentBlue,
        ),
      ),
    );
  }
}
