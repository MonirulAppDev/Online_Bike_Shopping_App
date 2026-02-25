import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/cart_item_model.dart';

class CartItemTile extends StatelessWidget {
  final CartItemModel cartItem;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const CartItemTile({
    super.key,
    required this.cartItem,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider, width: 0.8),
      ),
      child: Row(
        children: [
          _CartItemImage(
            imageAsset: cartItem.bike.imageAsset,
            bikeId: cartItem.bike.id,
          ),
          const SizedBox(width: 12),
          Expanded(child: _CartItemInfo(cartItem: cartItem)),
          _CartItemQuantityControl(
            cartItem: cartItem,
            onIncrease: onIncrease,
            onDecrease: onDecrease,
          ),
        ],
      ),
    );
  }
}

class _CartItemImage extends StatelessWidget {
  final String imageAsset;
  final String bikeId;

  const _CartItemImage({required this.imageAsset, required this.bikeId});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Hero(
          tag: 'cart_$bikeId',
          child: Image.asset(
            imageAsset,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => const Icon(
              Icons.directions_bike_rounded,
              color: AppColors.accentBlue,
              size: 30,
            ),
          ),
        ),
      ),
    );
  }
}

class _CartItemInfo extends StatelessWidget {
  final CartItemModel cartItem;

  const _CartItemInfo({required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          cartItem.bike.name,
          style: AppTextStyles.headlineSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          '\$ ${cartItem.bike.price.toStringAsFixed(2)}',
          style: AppTextStyles.priceStyle,
        ),
      ],
    );
  }
}

class _CartItemQuantityControl extends StatelessWidget {
  final CartItemModel cartItem;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const _CartItemQuantityControl({
    required this.cartItem,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _QuantityButton(
          icon: Icons.add_rounded,
          onTap: onIncrease,
          isPrimary: true,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '${cartItem.quantity}',
            style: AppTextStyles.headlineSmall,
          ),
        ),
        _QuantityButton(
          icon: Icons.remove_rounded,
          onTap: onDecrease,
          isPrimary: false,
        ),
      ],
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;

  const _QuantityButton({
    required this.icon,
    required this.onTap,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.accentBlue : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.textPrimary, size: 16),
      ),
    );
  }
}
