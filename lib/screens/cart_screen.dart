import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/cart_item_model.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatefulWidget {
  final List<CartItemModel> cartItems;
  final VoidCallback onCartUpdated;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.onCartUpdated,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _couponController = TextEditingController();
  double _discountPercent = 0;
  bool _couponApplied = false;
  bool _freeShipping = false;

  static const double _deliveryFee = 0;
  static const String _validCoupon = 'Bike30';

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _increaseQty(int index) {
    setState(() => widget.cartItems[index].quantity++);
    widget.onCartUpdated();
  }

  void _decreaseQty(int index) {
    if (widget.cartItems[index].quantity > 1) {
      setState(() => widget.cartItems[index].quantity--);
    } else {
      setState(() => widget.cartItems.removeAt(index));
    }
    widget.onCartUpdated();
  }

  void _applyCoupon() {
    final code = _couponController.text.trim();
    if (code == _validCoupon) {
      setState(() {
        _discountPercent = 30;
        _couponApplied = true;
        _freeShipping = true;
      });
    } else {
      setState(() {
        _discountPercent = 0;
        _couponApplied = false;
        _freeShipping = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid coupon code',
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
          ),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );
    }
  }

  double get _subtotal =>
      widget.cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  double get _discountAmount => _subtotal * _discountPercent / 100;

  double get _total => _subtotal - _discountAmount + _deliveryFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).maybePop(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.accentBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.chevron_left_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
        title: Text('My Shopping Cart', style: AppTextStyles.headlineLarge),
        centerTitle: true,
      ),
      body: widget.cartItems.isEmpty
          ? const _EmptyCart()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) => CartItemTile(
                      cartItem: widget.cartItems[index],
                      onIncrease: () => _increaseQty(index),
                      onDecrease: () => _decreaseQty(index),
                    ),
                  ),
                ),
                _CartSummaryPanel(
                  freeShipping: _freeShipping,
                  couponController: _couponController,
                  couponApplied: _couponApplied,
                  onApplyCoupon: _applyCoupon,
                  subtotal: _subtotal,
                  deliveryFee: _deliveryFee,
                  discountPercent: _discountPercent,
                  discountAmount: _discountAmount,
                  total: _total,
                ),
              ],
            ),
    );
  }
}

// ─── Empty Cart ───────────────────────────────────────────────────────────────

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: AppColors.textMuted.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text('Your cart is empty', style: AppTextStyles.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Add some bikes to get started!',
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}

// ─── Summary Panel ────────────────────────────────────────────────────────────

class _CartSummaryPanel extends StatelessWidget {
  final bool freeShipping;
  final TextEditingController couponController;
  final bool couponApplied;
  final VoidCallback onApplyCoupon;
  final double subtotal;
  final double deliveryFee;
  final double discountPercent;
  final double discountAmount;
  final double total;

  const _CartSummaryPanel({
    required this.freeShipping,
    required this.couponController,
    required this.couponApplied,
    required this.onApplyCoupon,
    required this.subtotal,
    required this.deliveryFee,
    required this.discountPercent,
    required this.discountAmount,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).padding.bottom + 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (freeShipping) _FreeShippingBadge(),
          if (freeShipping) const SizedBox(height: 12),
          _CouponRow(
            controller: couponController,
            applied: couponApplied,
            onApply: onApplyCoupon,
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: 12),
          _SummaryRow(
            label: 'Subtotal:',
            value: '\$${subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 6),
          _SummaryRow(
            label: 'Delivery Fee:',
            value: deliveryFee == 0
                ? '\$0'
                : '\$${deliveryFee.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 6),
          _SummaryRow(
            label: 'Discount:',
            value: discountPercent > 0 ? '${discountPercent.toInt()}%' : '—',
          ),
          const SizedBox(height: 10),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: 10),
          _TotalRow(total: total),
          const SizedBox(height: 16),
          _CheckoutButton(),
        ],
      ),
    );
  }
}

class _FreeShippingBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.local_shipping_rounded,
            color: AppColors.success,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            'Your cart qualifies for free shipping.',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.success),
          ),
        ],
      ),
    );
  }
}

class _CouponRow extends StatelessWidget {
  final TextEditingController controller;
  final bool applied;
  final VoidCallback onApply;

  const _CouponRow({
    required this.controller,
    required this.applied,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: applied ? AppColors.success : AppColors.divider,
                width: 1,
              ),
            ),
            child: TextField(
              controller: controller,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Bike30',
                hintStyle: AppTextStyles.bodyMedium,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                suffixIcon: applied
                    ? const Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.success,
                        size: 18,
                      )
                    : null,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onApply,
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.accentBlue,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentBlue.withValues(alpha: 0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text('Apply', style: AppTextStyles.labelLarge),
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMedium),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  final double total;

  const _TotalRow({required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Total:', style: AppTextStyles.headlineSmall),
        Text('\$${total.toStringAsFixed(2)}', style: AppTextStyles.priceLarge),
      ],
    );
  }
}

class _CheckoutButton extends StatelessWidget {
  const _CheckoutButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.accentBlue,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentBlue.withValues(alpha: 0.5),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Center(
                  child: Text('Checkout', style: AppTextStyles.headlineSmall),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
