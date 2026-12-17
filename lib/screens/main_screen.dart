import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/screens/cart_page.dart';
import 'package:uas_mobile_lanjut/screens/category_page.dart';
import 'package:uas_mobile_lanjut/screens/katalog_page.dart';
import 'package:uas_mobile_lanjut/screens/product_page.dart';
import 'package:uas_mobile_lanjut/screens/profile_page.dart';
import 'package:uas_mobile_lanjut/viewmodels/main_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/app_bottom_nav.dart';

class MainScreen extends StatefulWidget {
  final int initialIndex;

  const MainScreen({super.key, this.initialIndex = 0});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MainViewmodel _viewModel = MainViewmodel();


  @override
  void initState() {
    super.initState();
    _viewModel.init(widget.initialIndex);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    _viewModel.setTab(index);
  }

  Widget _buildPage(int index) {
    if (_viewModel.isAdmin) {
      switch (index) {
        case 0:
          return const CatalogPage();
        case 1:
          return CartPage(refreshTrigger: _viewModel.cartRefreshTick);
        case 2:
          return const ProductPage();
        case 3:
          return const CategoryPage();
        case 4:
          return const ProfilePage();
        default:
          return const CatalogPage();
      }
    } else {
      switch (index) {
        case 0:
          return const CatalogPage();
        case 1:
          return CartPage(refreshTrigger: _viewModel.cartRefreshTick);
        case 2:
          return const ProfilePage();
        default:
          return const CatalogPage();
      }

    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(listenable: _viewModel, builder: (context, _) {
      return Scaffold(
        body: IndexedStack(
          index: _viewModel.currentIndex,
          children: List.generate(
            _viewModel.isAdmin ? 5 : 3,
            (i) => _viewModel.isTabLoaded(i) ? _buildPage(i) : const SizedBox.shrink(),
          ),
        ),
        bottomNavigationBar: AppBottomNav(
          currentIndex: _viewModel.currentIndex,
          cartCount: 0,
          onTap: _onTabTapped,
          isAdmin: _viewModel.isAdmin,
        ),
      );
    });
  }
}
