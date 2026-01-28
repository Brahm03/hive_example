import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:liny_app/constants/colors/app_colors.dart';
import 'package:liny_app/constants/gen/assets.gen.dart';
import 'package:liny_app/mock/mock_data.dart';
import 'package:liny_app/model/car_rental_model.dart';
import 'package:liny_app/service/hive_service.dart';
import 'package:lottie/lottie.dart';

class LikeScreen extends StatefulWidget {
  const LikeScreen({super.key});

  @override
  State<LikeScreen> createState() => _LikeScreenState();
}

class _LikeScreenState extends State<LikeScreen> {
  List<CarRentalModel> cacheCars = [];
  void getFromCache() async {
    cacheCars = await HiveService().getCars();
  }

  @override
  void initState() {
    super.initState();
    getFromCache();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: kToolbarHeight),
              Text(
                'Liked Cars',
                style: GoogleFonts.workSans(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
              StreamBuilder(
                stream: Hive.openBox<CarRentalModel>('cars').asStream(),
                builder: (context, snapShot) {
                  if (snapShot.hasData) {
                    final data = snapShot.data?.values.toList() ?? [];
                    return GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(
                        horizontal: 72,
                        vertical: 40,
                      ),
                      shrinkWrap: true,
                      itemCount: data.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 24,
                        crossAxisSpacing: 24,
                        mainAxisExtent: 513,
                      ),
                      itemBuilder: (context, index) {
                        return SlideInDown(
                          duration: Duration(milliseconds: 800),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.grey,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.asset(
                                    'assets/images/car_picture.png',
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              data[index].name,
                                              style: GoogleFonts.workSans(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 24,
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                await HiveService().writeData(
                                                  data[index],
                                                );
                                              },
                                              child: Text(
                                                '\$${data[index].price}',
                                                style: GoogleFonts.workSans(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 24,
                                                  color: AppColors.primary,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              data[index].type,
                                              style: GoogleFonts.workSans(
                                                fontSize: 16,
                                              ),
                                            ),
                                            Text(
                                              'Per day',
                                              style: GoogleFonts.workSans(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 40),
                                        Row(
                                          children: [
                                            SvgPicture.asset(Assets.icons.gear),
                                            SizedBox(width: 10),

                                            Text(
                                              data[index].isAuto == true
                                                  ? 'Automatic'
                                                  : "Manual",
                                            ),
                                            SizedBox(width: 20),
                                            SvgPicture.asset(Assets.icons.fuel),
                                            SizedBox(width: 10),
                                            Text("PB-${data[index].fuel}"),
                                            SizedBox(width: 20),
                                            Visibility(
                                              visible: data[index].ac,
                                              child: SvgPicture.asset(
                                                Assets.icons.snow,
                                              ),
                                            ),
                                            SizedBox(width: 10),
                                            Visibility(
                                              visible: data[index].ac,
                                              child: Text("Air Conditioner"),
                                            ),
                                            SizedBox(width: 20),
                                          ],
                                        ),
                                        Spacer(),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    12,
                                                  ),
                                            ),
                                            backgroundColor: AppColors.primary,
                                            fixedSize: Size(
                                              MediaQuery.sizeOf(context).width,
                                              50,
                                            ),
                                          ),
                                          onPressed: () {
                                            Future.delayed(
                                              Duration(seconds: 3),
                                            ).then((v) {
                                              Navigator.pop(context);
                                            });
                                            showDialog(
                                              context: context,
                                              builder: (context) => Dialog(
                                                child: Container(
                                                  height: 300,
                                                  width: 400,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          30,
                                                        ),
                                                    border: Border(
                                                      left: BorderSide(
                                                        color:
                                                            AppColors.primary,
                                                        width: 5,
                                                      ),
                                                      right: BorderSide(
                                                        color:
                                                            AppColors.primary,
                                                        width: 5,
                                                      ),
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: LottieBuilder.asset(
                                                      'assets/lotties/done.json',
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                          child: Text(
                                            'Rent now',
                                            style: GoogleFonts.workSans(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.white,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 24),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
