import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/bike_model.dart';
import '../models/cart_item_model.dart';
import '../widgets/section_tab.dart';

class DetailScreen extends StatefulWidget {
  final BikeModel bike;
  final List<CartItemModel> cartItems;
  final VoidCallback onCartUpdated;

  const DetailScreen({
    super.key,
    required this.bike,
    required this.cartItems,
    required this.onCartUpdated,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0;
  bool _addedToCart = false;
  late AnimationController _animController;
  late Animation<double> _slideAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slideAnim = Tween<double>(begin: 60, end: 0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();

    // Check if already in cart
    _addedToCart = widget.cartItems.any((c) => c.bike.id == widget.bike.id);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _addToCart() {
    final existing = widget.cartItems
        .where((c) => c.bike.id == widget.bike.id)
        .toList();
    if (existing.isEmpty) {
      widget.cartItems.add(CartItemModel(bike: widget.bike));
    } else {
      existing.first.quantity++;
    }
    setState(() => _addedToCart = true);
    widget.onCartUpdated();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.bike.name} added to cart!',
          style: AppTextStyles.bodyMedium.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.accentBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Column(
            children: [
              _DetailHeroSection(bike: widget.bike),
              Expanded(
                child: AnimatedBuilder(
                  animation: _animController,
                  builder: (context, child) => Transform.translate(
                    offset: Offset(0, _slideAnim.value),
                    child: Opacity(opacity: _fadeAnim.value, child: child),
                  ),
                  child: _DetailContentSection(
                    bike: widget.bike,
                    selectedTab: _selectedTab,
                    onTabChanged: (t) => setState(() => _selectedTab = t),
                  ),
                ),
              ),
            ],
          ),
          // Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 16,
            child: _BackButton(),
          ),
          // Title
          Positioned(
            top: MediaQuery.of(context).padding.top + 14,
            left: 0,
            right: 0,
            child: Center(
              child: Text(widget.bike.name, style: AppTextStyles.headlineLarge),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _DetailBottomBar(
        bike: widget.bike,
        addedToCart: _addedToCart,
        onAddToCart: _addToCart,
      ),
    );
  }
}

// ─── Hero Section ─────────────────────────────────────────────────────────────

class _DetailHeroSection extends StatelessWidget {
  final BikeModel bike;

  const _DetailHeroSection({required this.bike});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -40,
            right: -40,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -30,
            left: 40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.04),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 60,
                left: 24,
                right: 24,
                bottom: 24,
              ),
              child: Hero(
                tag: 'bike_${bike.id}',
                child: Image.asset(
                  bike.imageAsset,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stack) => const Icon(
                    Icons.directions_bike_rounded,
                    size: 120,
                    color: Colors.white54,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Back Button ─────────────────────────────────────────────────────────────

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.accentBlue,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.chevron_left_rounded,
          color: Colors.white,
          size: 26,
        ),
      ),
    );
  }
}

// ─── Content Section ──────────────────────────────────────────────────────────

class _DetailContentSection extends StatelessWidget {
  final BikeModel bike;
  final int selectedTab;
  final void Function(int) onTabChanged;

  const _DetailContentSection({
    required this.bike,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          // Tabs
          Row(
            children: [
              const SizedBox(width: 16),
              SectionTab(
                label: 'Description',
                isSelected: selectedTab == 0,
                onTap: () => onTabChanged(0),
              ),
              SectionTab(
                label: 'Specification',
                isSelected: selectedTab == 1,
                onTap: () => onTabChanged(1),
              ),
            ],
          ),
          const Divider(color: AppColors.divider, height: 1),
          const SizedBox(height: 16),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOut,
              child: selectedTab == 0
                  ? _DescriptionTab(key: const ValueKey(0), bike: bike)
                  : _SpecificationTab(key: const ValueKey(1), bike: bike),
            ),
          ),
        ],
      ),
    );
  }
}

class _DescriptionTab extends StatelessWidget {
  final BikeModel bike;

  const _DescriptionTab({super.key, required this.bike});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(bike.name, style: AppTextStyles.headlineMedium),
          const SizedBox(height: 12),
          Text(bike.description, style: AppTextStyles.bodyLarge),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _SpecificationTab extends StatelessWidget {
  final BikeModel bike;

  const _SpecificationTab({super.key, required this.bike});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          ...bike.specifications.entries.map(
            (e) => _SpecRow(label: e.key, value: e.value),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final String label;
  final String value;

  const _SpecRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: AppTextStyles.bodyMedium),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Bottom Bar ───────────────────────────────────────────────────────────────

class _DetailBottomBar extends StatelessWidget {
  final BikeModel bike;
  final bool addedToCart;
  final VoidCallback onAddToCart;

  const _DetailBottomBar({
    required this.bike,
    required this.addedToCart,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider, width: 0.8)),
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Price', style: AppTextStyles.bodySmall),
              Text(
                '\$ ${bike.price.toStringAsFixed(2)}',
                style: AppTextStyles.priceLarge,
              ),
            ],
          ),
          const Spacer(),
          _AddToCartButton(added: addedToCart, onTap: onAddToCart),
        ],
      ),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  final bool added;
  final VoidCallback onTap;

  const _AddToCartButton({required this.added, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          color: added ? AppColors.success : AppColors.accentBlue,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentBlue.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              added ? Icons.check_rounded : Icons.shopping_cart_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              added ? 'In Cart' : 'Add to Cart',
              style: AppTextStyles.labelLarge,
            ),
          ],
        ),
      ),
    );
  }
}
