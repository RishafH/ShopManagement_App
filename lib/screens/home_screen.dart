import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../utils/theme.dart';
import 'billing_screen.dart';
import 'customers_screen.dart';
import 'inventory_screen.dart';
import 'purchases_screen.dart';
import 'expenses_screen.dart';
import 'reports_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> _menuItems = [
    {
      'icon': Icons.receipt_long_rounded,
      'title': 'Billing',
      'subtitle': 'Create invoices',
      'color': AppTheme.secondaryBlue,
      'gradient': [AppTheme.secondaryBlue, AppTheme.lightBlue],
    },
    {
      'icon': Icons.people_rounded,
      'title': 'Customers',
      'subtitle': 'Customer list',
      'color': AppTheme.primaryBlue,
      'gradient': [AppTheme.primaryBlue, AppTheme.darkBlue],
    },
    {
      'icon': Icons.shopping_bag_rounded,
      'title': 'Purchases',
      'subtitle': 'Material purchases',
      'color': AppTheme.lightBlue,
      'gradient': [AppTheme.lightBlue, AppTheme.accentBlue],
    },
    {
      'icon': Icons.account_balance_wallet_rounded,
      'title': 'Expenses',
      'subtitle': 'Business expenses',
      'color': AppTheme.darkBlue,
      'gradient': [AppTheme.darkBlue, AppTheme.primaryBlue],
    },
    {
      'icon': Icons.inventory_rounded,
      'title': 'Inventory',
      'subtitle': 'Stock management',
      'color': AppTheme.secondaryBlue,
      'gradient': [AppTheme.secondaryBlue, AppTheme.lightBlue],
    },
    {
      'icon': Icons.assessment_rounded,
      'title': 'Reports',
      'subtitle': 'Analytics',
      'color': AppTheme.primaryBlue,
      'gradient': [AppTheme.primaryBlue, AppTheme.secondaryBlue],
    },
  ];

  final List<Map<String, dynamic>> _quickStats = [
    {
      'title': 'Today Bills Amount',
      'value': '\$3,250',
      'icon': Icons.receipt_long_rounded,
      'color': AppTheme.success,
      'trend': '+18%',
    },
    {
      'title': 'Today\'s Purchases',
      'value': '\$1,840',
      'icon': Icons.shopping_bag_rounded,
      'color': AppTheme.warning,
      'trend': '+12%',
    },
    {
      'title': 'Today\'s Expenses',
      'value': '\$920',
      'icon': Icons.account_balance_wallet_rounded,
      'color': AppTheme.secondaryBlue,
      'trend': '-5%',
    },
    {
      'title': 'Total Customers',
      'value': '186',
      'icon': Icons.people_rounded,
      'color': AppTheme.success,
      'trend': '+24',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;
    final horizontalPadding = screenWidth * 0.05; // 5% of screen width

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryBlue.withOpacity(0.05),
              AppTheme.white,
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.all(horizontalPadding),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.gradientStart, AppTheme.gradientEnd],
                    ),
                    borderRadius: BorderRadius.circular(screenWidth * 0.06),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryBlue.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: screenWidth * 0.14,
                        height: screenWidth * 0.14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.white,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.white.withOpacity(0.3),
                              blurRadius: 15,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        padding: EdgeInsets.all(screenWidth * 0.02),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/applogo.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.04),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'LalaAdsZone',
                                style: GoogleFonts.righteous(
                                  fontSize: screenWidth * 0.06,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.white,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Manage Your Business',
                                style: GoogleFonts.poppins(
                                  fontSize: screenWidth * 0.03,
                                  color: AppTheme.white.withOpacity(0.9),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(screenWidth * 0.03),
                        decoration: BoxDecoration(
                          color: AppTheme.white.withOpacity(0.2),
                          borderRadius:
                              BorderRadius.circular(screenWidth * 0.03),
                        ),
                        child: Icon(
                          Icons.notifications_rounded,
                          color: AppTheme.white,
                          size: screenWidth * 0.06,
                        ),
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: -0.2, end: 0),
              ),

              // Quick Stats
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Stats',
                        style: GoogleFonts.poppins(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryBlue,
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 200.ms)
                          .slideX(begin: -0.2, end: 0),
                      SizedBox(height: screenHeight * 0.02),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: screenHeight * 0.2,
                        ),
                        child: AnimationLimiter(
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.02),
                            itemCount: _quickStats.length,
                            itemBuilder: (context, index) {
                              final stat = _quickStats[index];
                              final cardWidth = screenWidth * 0.38;
                              return AnimationConfiguration.staggeredList(
                                position: index,
                                duration: const Duration(milliseconds: 500),
                                child: SlideAnimation(
                                  horizontalOffset: 50,
                                  child: FadeInAnimation(
                                    child: Container(
                                      width: cardWidth,
                                      margin: EdgeInsets.only(
                                          right: screenWidth * 0.04,
                                          left: index == 0
                                              ? screenWidth * 0.01
                                              : 0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            screenWidth * 0.05),
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.3),
                                          width: 1.5,
                                        ),
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.white.withOpacity(0.25),
                                            Colors.white.withOpacity(0.1),
                                          ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.08),
                                            blurRadius: 30,
                                            offset: const Offset(0, 10),
                                            spreadRadius: -5,
                                          ),
                                          BoxShadow(
                                            color:
                                                Colors.white.withOpacity(0.5),
                                            blurRadius: 20,
                                            offset: const Offset(-5, -5),
                                            spreadRadius: -5,
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(
                                            screenWidth * 0.05),
                                        child: BackdropFilter(
                                          filter: ImageFilter.blur(
                                            sigmaX: 25,
                                            sigmaY: 25,
                                          ),
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: screenWidth * 0.03,
                                              vertical: screenHeight * 0.01,
                                            ),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  Colors.white
                                                      .withOpacity(0.15),
                                                  Colors.white
                                                      .withOpacity(0.05),
                                                ],
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Flexible(
                                                      child: Container(
                                                        padding: EdgeInsets.all(
                                                            screenWidth *
                                                                0.018),
                                                        decoration:
                                                            BoxDecoration(
                                                          gradient:
                                                              LinearGradient(
                                                            begin: Alignment
                                                                .topLeft,
                                                            end: Alignment
                                                                .bottomRight,
                                                            colors: [
                                                              Colors.white
                                                                  .withOpacity(
                                                                      0.2),
                                                              Colors.white
                                                                  .withOpacity(
                                                                      0.05),
                                                            ],
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                  screenWidth *
                                                                      0.025),
                                                          border: Border.all(
                                                            color: Colors.white
                                                                .withOpacity(
                                                                    0.3),
                                                            width: 1.5,
                                                          ),
                                                        ),
                                                        child: Icon(
                                                          stat['icon'],
                                                          color: Colors
                                                              .grey.shade800,
                                                          size: screenWidth *
                                                              0.055,
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width: screenWidth *
                                                            0.008),
                                                    Flexible(
                                                      child: FittedBox(
                                                        fit: BoxFit.scaleDown,
                                                        child: Text(
                                                          stat['trend'],
                                                          style: GoogleFonts
                                                              .poppins(
                                                            fontSize:
                                                                screenWidth *
                                                                    0.027,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: stat['trend']
                                                                    .startsWith(
                                                                        '+')
                                                                ? AppTheme
                                                                    .success
                                                                : AppTheme
                                                                    .error,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                    height:
                                                        screenHeight * 0.003),
                                                FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text(
                                                    stat['value'],
                                                    style: GoogleFonts.poppins(
                                                      fontSize:
                                                          screenWidth * 0.05,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          Colors.grey.shade900,
                                                    ),
                                                  ),
                                                ),
                                                FittedBox(
                                                  fit: BoxFit.scaleDown,
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text(
                                                    stat['title'],
                                                    style: GoogleFonts.poppins(
                                                      fontSize:
                                                          screenWidth * 0.026,
                                                      color:
                                                          Colors.grey.shade600,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                        .animate(
                                          onPlay: (controller) =>
                                              controller.repeat(),
                                        )
                                        .slideX(
                                          begin: 1.5,
                                          end: -1.5,
                                          duration: 15000.ms,
                                          curve: Curves.linear,
                                        ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: screenHeight * 0.03)),

              // Menu Grid
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Text(
                    'Management',
                    style: GoogleFonts.poppins(
                      fontSize: screenWidth * 0.05,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                    ),
                  ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.2, end: 0),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: screenHeight * 0.02)),

              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: screenWidth * 0.04,
                    crossAxisSpacing: screenWidth * 0.04,
                    childAspectRatio: isSmallScreen ? 0.85 : 0.9,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final item = _menuItems[index];
                      return AnimationConfiguration.staggeredGrid(
                        position: index,
                        duration: const Duration(milliseconds: 600),
                        columnCount: 2,
                        child: ScaleAnimation(
                          child: FadeInAnimation(
                            child: GestureDetector(
                              onTap: () => _navigateToScreen(context, index),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final availableHeight = constraints.maxHeight;
                                  return Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: item['gradient'],
                                      ),
                                      borderRadius: BorderRadius.circular(
                                          screenWidth * 0.06),
                                      boxShadow: [
                                        BoxShadow(
                                          color: item['color'].withOpacity(0.4),
                                          blurRadius: 20,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: constraints.maxWidth * 0.08,
                                        vertical: availableHeight * 0.1,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            flex: 3,
                                            child: Container(
                                              padding: EdgeInsets.all(
                                                  screenWidth * 0.03),
                                              decoration: BoxDecoration(
                                                color: AppTheme.white
                                                    .withOpacity(0.2),
                                                shape: BoxShape.circle,
                                              ),
                                              child: FittedBox(
                                                child: Icon(
                                                  item['icon'],
                                                  size: screenWidth * 0.09,
                                                  color: AppTheme.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              height: availableHeight * 0.05),
                                          Flexible(
                                            flex: 1,
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                item['title'],
                                                style: GoogleFonts.poppins(
                                                  fontSize: screenWidth * 0.042,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppTheme.white,
                                                ),
                                                textAlign: TextAlign.center,
                                                maxLines: 1,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              height: availableHeight * 0.02),
                                          Flexible(
                                            flex: 1,
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Text(
                                                item['subtitle'],
                                                style: GoogleFonts.poppins(
                                                  fontSize: screenWidth * 0.028,
                                                  color: AppTheme.white
                                                      .withOpacity(0.9),
                                                ),
                                                textAlign: TextAlign.center,
                                                maxLines: 1,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: _menuItems.length,
                  ),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: screenHeight * 0.03)),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToScreen(BuildContext context, int index) {
    Widget screen;
    switch (index) {
      case 0:
        screen = const BillingScreen();
        break;
      case 1:
        screen = const CustomersScreen();
        break;
      case 2:
        screen = const PurchasesScreen();
        break;
      case 3:
        screen = const ExpensesScreen();
        break;
      case 4:
        screen = const InventoryScreen();
        break;
      case 5:
        screen = const ReportsScreen();
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Coming Soon!',
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: AppTheme.secondaryBlue,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              )),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }
}
