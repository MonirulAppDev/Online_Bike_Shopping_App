import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../data/bike_data.dart';
import '../models/bike_model.dart';
import '../models/cart_item_model.dart';
import '../widgets/bike_card.dart';
import '../widgets/category_chip.dart';
import 'detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<CartItemModel> cartItems;
  final VoidCallback onCartUpdated;

  const HomeScreen({
    super.key,
    required this.cartItems,
    required this.onCartUpdated,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final PageController _bannerController = PageController();
  String _selectedCategory = 'All';
  final Set<String> _favorites = {};
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  final List<Map<String, dynamic>> _bannerItems = [
    {
      'title': '30% Off',
      'subtitle': 'Premium Road Bikes',
      'bike': BikeData.bikes[3],
    },
    {
      'title': 'New Arrivals',
      'subtitle': 'Explore the Collection',
      'bike': BikeData.bikes[0],
    },
    {
      'title': 'Best Seller',
      'subtitle': 'Pilot Chromoly 520',
      'bike': BikeData.bikes[1],
    },
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _bannerController.dispose();
    _animController.dispose();
    super.dispose();
  }

  List<BikeModel> get _filteredBikes {
    if (_selectedCategory == 'All') return BikeData.bikes;
    return BikeData.bikes.where((b) => b.type == _selectedCategory).toList();
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favorites.contains(id)) {
        _favorites.remove(id);
      } else {
        _favorites.add(id);
      }
    });
  }

  void _navigateToDetail(BikeModel bike) {
    Navigator.of(context)
        .push(
          _slidePageRoute(
            DetailScreen(
              bike: bike,
              cartItems: widget.cartItems,
              onCartUpdated: widget.onCartUpdated,
            ),
          ),
        )
        .then((_) => setState(() {}));
  }

  PageRoute _slidePageRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: const Duration(milliseconds: 380),
      reverseTransitionDuration: const Duration(milliseconds: 320),
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _HomeAppBar(cartCount: widget.cartItems.length),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    _BannerCarousel(
                      controller: _bannerController,
                      bannerItems: _bannerItems,
                      onBikeTap: _navigateToDetail,
                    ),
                    const SizedBox(height: 20),
                    _CategoryFilter(
                      selectedCategory: _selectedCategory,
                      onCategoryChanged: (cat) {
                        setState(() {
                          _selectedCategory = cat;
                          _animController.reset();
                          _animController.forward();
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              _BikeGrid(
                bikes: _filteredBikes,
                favorites: _favorites,
                onTap: _navigateToDetail,
                onFavoriteTap: _toggleFavorite,
                fadeAnimation: _fadeAnim,
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── App Bar ─────────────────────────────────────────────────────────────────

class _HomeAppBar extends StatelessWidget {
  final int cartCount;

  const _HomeAppBar({required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      floating: true,
      pinned: false,
      title: Text('Choose Your Bike', style: AppTextStyles.headlineLarge),
      centerTitle: true,
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
          decoration: BoxDecoration(
            color: AppColors.accentBlue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(
              Icons.search_rounded,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          ),
        ),
      ],
    );
  }
}

// ─── Banner Carousel ──────────────────────────────────────────────────────────

class _BannerCarousel extends StatelessWidget {
  final PageController controller;
  final List<Map<String, dynamic>> bannerItems;
  final void Function(BikeModel) onBikeTap;

  const _BannerCarousel({
    required this.controller,
    required this.bannerItems,
    required this.onBikeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            height: 190,
            child: PageView.builder(
              controller: controller,
              itemCount: bannerItems.length,
              itemBuilder: (context, index) {
                final item = bannerItems[index];
                return _BannerItem(
                  title: item['title'] as String,
                  subtitle: item['subtitle'] as String,
                  bike: item['bike'] as BikeModel,
                  onTap: () => onBikeTap(item['bike'] as BikeModel),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          SmoothPageIndicator(
            controller: controller,
            count: bannerItems.length,
            effect: ExpandingDotsEffect(
              activeDotColor: AppColors.accentBlue,
              dotColor: AppColors.surfaceLight,
              dotHeight: 6,
              dotWidth: 6,
              expansionFactor: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final BikeModel bike;
  final VoidCallback onTap;

  const _BannerItem({
    required this.title,
    required this.subtitle,
    required this.bike,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          gradient: AppColors.heroGradient,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            // Decorative circle
            Positioned(
              top: -30,
              right: -30,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              left: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.04),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            subtitle,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(title, style: AppTextStyles.discount),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Hero(
                      tag: 'bike_${bike.id}',
                      child: Image.asset(
                        bike.imageAsset,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stack) => const Icon(
                          Icons.directions_bike_rounded,
                          size: 80,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Category Filter ──────────────────────────────────────────────────────────

class _CategoryFilter extends StatelessWidget {
  final String selectedCategory;
  final void Function(String) onCategoryChanged;

  const _CategoryFilter({
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        children: [
          CategoryChip(
            label: 'All',
            isSelected: selectedCategory == 'All',
            onTap: () => onCategoryChanged('All'),
          ),
          const SizedBox(width: 8),
          CategoryChip(
            label: '',
            icon: Icons.directions_bike_rounded,
            isSelected: selectedCategory == 'road',
            onTap: () => onCategoryChanged('road'),
          ),
          const SizedBox(width: 8),
          CategoryChip(
            label: '',
            icon: Icons.terrain_rounded,
            isSelected: selectedCategory == 'mountain',
            onTap: () => onCategoryChanged('mountain'),
          ),
          const SizedBox(width: 8),
          CategoryChip(
            label: '',
            icon: Icons.sports_motorsports_rounded,
            isSelected: selectedCategory == 'helmet',
            onTap: () => onCategoryChanged('helmet'),
          ),
        ],
      ),
    );
  }
}

// ─── Bike Grid ────────────────────────────────────────────────────────────────

class _BikeGrid extends StatelessWidget {
  final List<BikeModel> bikes;
  final Set<String> favorites;
  final void Function(BikeModel) onTap;
  final void Function(String) onFavoriteTap;
  final Animation<double> fadeAnimation;

  const _BikeGrid({
    required this.bikes,
    required this.favorites,
    required this.onTap,
    required this.onFavoriteTap,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    if (bikes.isEmpty) {
      return const SliverFillRemaining(
        child: Center(
          child: Text(
            'No products found',
            style: TextStyle(color: AppColors.textMuted),
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          final bike = bikes[index];
          return _AnimatedGridCell(
            index: index,
            fadeAnimation: fadeAnimation,
            child: BikeCard(
              bike: bike,
              isFavorite: favorites.contains(bike.id),
              onTap: () => onTap(bike),
              onFavoriteTap: () => onFavoriteTap(bike.id),
            ),
          );
        }, childCount: bikes.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.75,
        ),
      ),
    );
  }
}

class _AnimatedGridCell extends StatelessWidget {
  final int index;
  final Animation<double> fadeAnimation;
  final Widget child;

  const _AnimatedGridCell({
    required this.index,
    required this.fadeAnimation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final delay = (index * 0.08).clamp(0.0, 0.6);
    final delayedAnim = CurvedAnimation(
      parent: fadeAnimation,
      curve: Interval(delay, 1.0, curve: Curves.easeOut),
    );
    return AnimatedBuilder(
      animation: delayedAnim,
      builder: (context, child) => FadeTransition(
        opacity: delayedAnim,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.15),
            end: Offset.zero,
          ).animate(delayedAnim),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
