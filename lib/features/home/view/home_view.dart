import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_strings.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_tff.dart';

import '../../../core/constants/app_colors.dart';




class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<String> categories = [
    "All",
    "Combos",
    "Sliders",
    "Classics",
  ];
  int selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              alignment: Alignment.topLeft,
                margin: const EdgeInsets.only(top: 80,left: 30),
              height: 130,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                              height: 100,
                              child: SvgPicture.asset("assets/images/sufra_logo.svg",color: AppColors.primaryColor,)),
                          CustomText(text: "Hello, Ahmed!", size: 16, fontWeight: FontWeight.bold,color: Colors.grey,),
                        ],
                      ),
                    ),
                    Spacer(),
                    Expanded(
                      child: CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.green,
                      )
                    ),
                  ],
                )),
          ),
          // ---------- SEARCH BAR ----------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: TextField(

                  cursorColor: AppColors.primaryColor,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    hintText: "Search for food",
                    prefixIcon: Icon(Icons.search,size: 40,),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none
                    ),
                  ),
                ),
              )
            ),
          ),
          // ---------- GAP ----------
          SliverToBoxAdapter(
            child: const Gap(20),
          ),
          // ---------- CATEGORIES LIST ----------
          SliverToBoxAdapter(
            child: SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      decoration: BoxDecoration(
                        color: selectedCategoryIndex==index? AppColors.primaryColor : AppColors.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: Center(
                        child: Text(
                          category,
                          style: TextStyle(
                            color: selectedCategoryIndex==index? AppColors.secondaryColor : AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // ---------- GAP ----------
          SliverToBoxAdapter(
            child: const Gap(20),
          ),
          // ---------- ITEMS GRID ----------
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,          // صفين في كل صف
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: .8,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          spreadRadius: 1,
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              'https://picsum.photos/200?random=$index',
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Food Item $index",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
                childCount: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
