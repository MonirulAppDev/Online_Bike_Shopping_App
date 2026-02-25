import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/cart_item_model.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'analytics_screen.dart';
import 'blog_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final List<CartItemModel> _cartItems = [];
  late AnimationController _navAnimController;
  late Animation<double> _navAnim;

  @override
  void initState() {
    super.initState();
    _navAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _navAnim = CurvedAnimation(
      parent: _navAnimController,
      curve: Curves.easeOutCubic,
    );
    _navAnimController.value = 1.0;
  }

  @override
  void dispose() {
    _navAnimController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (index == _currentIndex) return;
    _navAnimController.reset();
    setState(() => _currentIndex = index);
    _navAnimController.forward();
  }

  void _onCartUpdated() => setState(() {});

  List<Widget> get _pages => [
    HomeScreen(cartItems: _cartItems, onCartUpdated: _onCartUpdated),
    const AnalyticsScreen(),
    CartScreen(cartItems: _cartItems, onCartUpdated: _onCartUpdated),
    const ProfileScreen(),
    const BlogScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AnimatedBuilder(
        animation: _navAnim,
        builder: (context, child) {
          return FadeTransition(
            opacity: _navAnim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.04),
                end: Offset.zero,
              ).animate(_navAnim),
              child: child,
            ),
          );
        },
        child: IndexedStack(index: _currentIndex, children: _pages),
      ),
      bottomNavigationBar: AnimatedBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
