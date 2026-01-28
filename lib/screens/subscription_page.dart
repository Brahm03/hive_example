import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liny_app/constants/colors/app_colors.dart';
import 'package:liny_app/constants/gen/assets.gen.dart';
import 'package:liny_app/widgets/payment_widget.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  List<String> plans = [
    'Use all Linear features on the go',
    'View, edit and create issues',
    'Plan Cycles and Projects',
    'Access Active issues and Backlog',
    'iOS widgets & shortcuts',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: ElevatedButton(
        onPressed: () {},
        child: Text(
          'Start 7-day trial',
          style: GoogleFonts.ibmPlexSans(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentGeometry.topRight,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(CupertinoIcons.xmark),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'liny',
                          child: SvgPicture.asset(
                            Assets.icons.logo,
                            height: 32,
                            width: 32,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Liny',
                          style: GoogleFonts.ibmPlexSans(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: List.generate(
                        plans.length,
                        (index) => Row(
                          children: [
                            BounceIn(
                              delay: Duration(milliseconds: 700),
                              child: Icon(Icons.check),
                            ),
                            SizedBox(width: 8),
                            SlideInLeft(
                              from: -500,
                              delay: Duration(milliseconds: 700),
                              child: Text(plans[index]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 6,
              child: Container(
                color: AppColors.darkPurple,
                child: Column(
                  children: [
                    TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      controller: _tabController,
                      tabs: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 10,
                                backgroundImage: NetworkImage(
                                  'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=1288&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Personal',
                                style: GoogleFonts.ibmPlexSans(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),

                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 10,
                                backgroundImage: NetworkImage(
                                  'https://images.unsplash.com/photo-1535957998253-26ae1ef29506?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Workspace',
                                style: GoogleFonts.ibmPlexSans(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 28),
                    SizedBox(
                      height: 300,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          Column(
                            children: [
                              PaymentWidget(
                                isActive: true,
                                title: 'Annual',
                                subTitle: '\$3.99/mo (\$47.99)',
                                hasTrailing: true,
                              ),
                              SizedBox(height: 12),
                              PaymentWidget(
                                isActive: false,
                                title: 'Monthly',
                                subTitle: '\$6.99/mo',
                                hasTrailing: false,
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              PaymentWidget(
                                isActive: true,
                                title: 'Annual',
                                subTitle: '\$9.99/mo',
                                hasTrailing: true,
                              ),
                              SizedBox(height: 12),
                              PaymentWidget(
                                isActive: false,
                                title: 'Monthly',
                                subTitle: '\$12.99/mo',
                                hasTrailing: false,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
