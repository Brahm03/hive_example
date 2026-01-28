import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liny_app/constants/colors/app_colors.dart';
import 'package:liny_app/mock/mock_data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _listViewController = ScrollController();
  final TextEditingController _taskNameController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  bool isButtonVisible = false;
  List<String> prorities = ['low', 'medium', 'high'];
  int tanlanganPro = -1;

  @override
  void initState() {
    super.initState();
    _listViewController.addListener(() {
      print('Position -> ${_listViewController.position.pixels}');
      if (_listViewController.position.pixels >=
          _listViewController.position.maxScrollExtent) {
        print('Oxiriga keldi');
        isButtonVisible = true;
        setState(() {});
      } else {
        isButtonVisible = false;
        setState(() {});
      }
    });
  }

  // * eng oxirida ishga tushadi
  @override
  void dispose() {
    super.dispose();
    _listViewController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Switch(
            value: AdaptiveTheme.of(context).mode == AdaptiveThemeMode.dark,
            onChanged: (v) {
              if (AdaptiveTheme.of(context).mode == AdaptiveThemeMode.light) {
                AdaptiveTheme.of(context).setDark();
              } else {
                AdaptiveTheme.of(context).setLight();
              }
            },
          ),
        ],
        centerTitle: false,
        title: Row(
          children: [
            Icon(CupertinoIcons.clock),
            SizedBox(width: 5),
            Text('Draft'),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              'Recent',
              style: GoogleFonts.ibmPlexSans(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 111,
            child: Scrollbar(
              child: ListView.builder(
                controller: _listViewController,
                itemCount: isButtonVisible == true
                    ? tasklar.length + 1
                    : tasklar.length,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  if (isButtonVisible == true && index == tasklar.length) {
                    return IconButton.filled(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => Container(
                            decoration: BoxDecoration(
                              color: AppColors.darkPurple,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 10,
                                    width: 60,
                                    margin: EdgeInsets.only(bottom: 20),
                                    decoration: BoxDecoration(
                                      color: AppColors.black,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                  InputWidget(controller: _taskNameController),
                                  SizedBox(height: 20),
                                  InputWidget(controller: _imageController),
                                  SizedBox(height: 20),
                                  Row(
                                    children: List.generate(
                                      prorities.length,
                                      (index) => GestureDetector(
                                        onTap: () {
                                          tanlanganPro = index;
                                          setState(() {});
                                        },
                                        child: Chip(
                                          label: Text(prorities[index]),
                                          backgroundColor: index == tanlanganPro
                                              ? AppColors.primary
                                              : AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  CupertinoButton.filled(
                                    child: Text('Save'),
                                    onPressed: () {
                                      tasklar.add(
                                        TaskModel(
                                          name: _taskNameController.text,
                                          description: '',
                                          image: _imageController.text,
                                          prority: prorities[tanlanganPro],
                                        ),
                                      );
                                      setState(() {});
                                      _taskNameController.clear();
                                      _imageController.clear();
                                      tanlanganPro = -1;
                                      Navigator.pop(context);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      icon: Icon(Icons.add),
                    );
                  } else {
                    return Container(
                      width: 161,
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color:
                            AdaptiveTheme.of(context).mode ==
                                AdaptiveThemeMode.light
                            ? AppColors.primary
                            : AppColors.darkPurple,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage(tasklar[index].image),
                          ),
                          SizedBox(height: 12),
                          Text(
                            tasklar[index].name.toString(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.ibmPlexSans(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          ),
          Scrollbar(
            child: GridView.builder(
              itemCount: tasklar.length,
              scrollDirection: Axis.vertical,
              shrinkWrap: true, // * vertical direction auto space
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Expanded(
                      flex: 7,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(tasklar[index].image),
                      ),
                    ),
                    SizedBox(height: 10),
                    Expanded(flex: 3, child: Text(tasklar[index].description)),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class InputWidget extends StatelessWidget {
  const InputWidget({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}
