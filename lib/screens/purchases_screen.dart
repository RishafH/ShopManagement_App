import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../utils/theme.dart';

class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen({super.key});

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  final List<Map<String, dynamic>> _purchases = [
    {
      'id': 'PUR-001',
      'supplier': 'Vinyl Materials Co.',
      'item': 'Vinyl Sticker Paper',
      'quantity': 1000,
      'unit': 'sheets',
      'amount': '\$450',
      'date': '2025-12-28',
      'status': 'Completed',
    },
    {
      'id': 'PUR-002',
      'supplier': 'Print Supplies Ltd',
      'item': 'Glossy Finish Rolls',
      'quantity': 50,
      'unit': 'rolls',
      'amount': '\$320',
      'date': '2025-12-25',
      'status': 'Pending',
    },
    {
      'id': 'PUR-003',
      'supplier': 'Equipment Store',
      'item': 'Die-Cut Blades',
      'quantity': 10,
      'unit': 'pcs',
      'amount': '\$85',
      'date': '2025-12-22',
      'status': 'Completed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenWidth * 0.05;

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
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: screenHeight * 0.02,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.gradientStart, AppTheme.gradientEnd],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(screenWidth * 0.08),
                    bottomRight: Radius.circular(screenWidth * 0.08),
                  ),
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
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios_rounded,
                          color: AppTheme.white, size: screenWidth * 0.06),
                    ),
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Purchases',
                          style: GoogleFonts.poppins(
                            fontSize: screenWidth * 0.06,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.add_shopping_cart_rounded,
                          color: AppTheme.white, size: screenWidth * 0.06),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              // Purchases List
              Expanded(
                child: AnimationLimiter(
                  child: ListView.builder(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    itemCount: _purchases.length,
                    itemBuilder: (context, index) {
                      final purchase = _purchases[index];
                      return AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 500),
                        child: SlideAnimation(
                          verticalOffset: 50,
                          child: FadeInAnimation(
                            child: Container(
                              margin:
                                  EdgeInsets.only(bottom: screenHeight * 0.02),
                              padding: EdgeInsets.all(screenWidth * 0.05),
                              decoration: BoxDecoration(
                                color: AppTheme.white,
                                borderRadius:
                                    BorderRadius.circular(screenWidth * 0.05),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        AppTheme.primaryBlue.withOpacity(0.1),
                                    blurRadius: 15,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          purchase['id'],
                                          style: GoogleFonts.poppins(
                                            fontSize: screenWidth * 0.04,
                                            fontWeight: FontWeight.bold,
                                            color: AppTheme.primaryBlue,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: screenWidth * 0.03,
                                          vertical: screenHeight * 0.008,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _getStatusColor(
                                                  purchase['status'])
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                              screenWidth * 0.03),
                                        ),
                                        child: Text(
                                          purchase['status'],
                                          style: GoogleFonts.poppins(
                                            fontSize: screenWidth * 0.03,
                                            fontWeight: FontWeight.w600,
                                            color: _getStatusColor(
                                                purchase['status']),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.015),
                                  Row(
                                    children: [
                                      Icon(Icons.store_rounded,
                                          size: screenWidth * 0.04,
                                          color: AppTheme.darkGray),
                                      SizedBox(width: screenWidth * 0.02),
                                      Flexible(
                                        child: Text(
                                          purchase['supplier'],
                                          style: GoogleFonts.poppins(
                                            fontSize: screenWidth * 0.035,
                                            color: AppTheme.darkGray,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.01),
                                  Row(
                                    children: [
                                      Icon(Icons.inventory_2_rounded,
                                          size: screenWidth * 0.04,
                                          color: AppTheme.darkGray),
                                      SizedBox(width: screenWidth * 0.02),
                                      Expanded(
                                        child: Text(
                                          purchase['item'],
                                          style: GoogleFonts.poppins(
                                            fontSize: screenWidth * 0.035,
                                            color: AppTheme.darkGray,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        '${purchase['quantity']} ${purchase['unit']}',
                                        style: GoogleFonts.poppins(
                                          fontSize: screenWidth * 0.035,
                                          fontWeight: FontWeight.w600,
                                          color: AppTheme.primaryBlue,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Divider(height: screenHeight * 0.03),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        purchase['date'],
                                        style: GoogleFonts.poppins(
                                          fontSize: screenWidth * 0.03,
                                          color: AppTheme.darkGray,
                                        ),
                                      ),
                                      Text(
                                        purchase['amount'],
                                        style: GoogleFonts.poppins(
                                          fontSize: screenWidth * 0.045,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.error,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return AppTheme.warning;
      case 'Completed':
        return AppTheme.success;
      default:
        return AppTheme.darkGray;
    }
  }
}
