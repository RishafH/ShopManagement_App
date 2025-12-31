import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../utils/theme.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Map<String, dynamic>> _expenses = [
    {
      'id': 'EXP-001',
      'category': 'Rent',
      'description': 'Office Rent - December',
      'amount': '\$1,200',
      'date': '2025-12-01',
      'paymentMethod': 'Bank Transfer',
    },
    {
      'id': 'EXP-002',
      'category': 'Utilities',
      'description': 'Electricity Bill',
      'amount': '\$180',
      'date': '2025-12-15',
      'paymentMethod': 'Cash',
    },
    {
      'id': 'EXP-003',
      'category': 'Salaries',
      'description': 'Staff Salaries - December',
      'amount': '\$3,500',
      'date': '2025-12-28',
      'paymentMethod': 'Bank Transfer',
    },
    {
      'id': 'EXP-004',
      'category': 'Transportation',
      'description': 'Delivery Vehicle Fuel',
      'amount': '\$95',
      'date': '2025-12-20',
      'paymentMethod': 'Cash',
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
                          'Expenses',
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
                      icon: Icon(Icons.add_circle_rounded,
                          color: AppTheme.white, size: screenWidth * 0.06),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.02),

              // Expenses List
              Expanded(
                child: AnimationLimiter(
                  child: ListView.builder(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    itemCount: _expenses.length,
                    itemBuilder: (context, index) {
                      final expense = _expenses[index];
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
                                          expense['id'],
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
                                          color: _getCategoryColor(
                                                  expense['category'])
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                              screenWidth * 0.03),
                                        ),
                                        child: Text(
                                          expense['category'],
                                          style: GoogleFonts.poppins(
                                            fontSize: screenWidth * 0.03,
                                            fontWeight: FontWeight.w600,
                                            color: _getCategoryColor(
                                                expense['category']),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.015),
                                  Text(
                                    expense['description'],
                                    style: GoogleFonts.poppins(
                                      fontSize: screenWidth * 0.038,
                                      color: AppTheme.darkGray,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.01),
                                  Row(
                                    children: [
                                      Icon(Icons.payment_rounded,
                                          size: screenWidth * 0.04,
                                          color: AppTheme.darkGray),
                                      SizedBox(width: screenWidth * 0.02),
                                      Text(
                                        expense['paymentMethod'],
                                        style: GoogleFonts.poppins(
                                          fontSize: screenWidth * 0.032,
                                          color: AppTheme.darkGray,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Divider(height: screenHeight * 0.03),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.calendar_today,
                                              size: screenWidth * 0.035,
                                              color: AppTheme.darkGray),
                                          SizedBox(width: screenWidth * 0.01),
                                          Text(
                                            expense['date'],
                                            style: GoogleFonts.poppins(
                                              fontSize: screenWidth * 0.03,
                                              color: AppTheme.darkGray,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        expense['amount'],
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

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Rent':
        return AppTheme.primaryBlue;
      case 'Utilities':
        return AppTheme.warning;
      case 'Salaries':
        return AppTheme.secondaryBlue;
      case 'Transportation':
        return AppTheme.lightBlue;
      default:
        return AppTheme.darkGray;
    }
  }
}
