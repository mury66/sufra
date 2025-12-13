import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';
import '../widgets/card_item.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<String> categories = ["All", "Combos", "Sliders", "Classics"];
  int selectedCategoryIndex = 0;

  // ---------- PAGINATION ----------
  int currentPage = 1;
  int itemsPerPage = 10;
  int totalItems = 40;

  final ScrollController _scrollController = ScrollController();

  int get totalPages => (totalItems / itemsPerPage).ceil();

  List<int> get paginatedItems {
    int startIndex = (currentPage - 1) * itemsPerPage;
    int endIndex = startIndex + itemsPerPage;
    if (endIndex > totalItems) endIndex = totalItems;

    return List.generate(endIndex - startIndex, (i) => startIndex + i);
  }

  void changePage(int page) {
    setState(() {
      currentPage = page;
    });

    // ---------- AUTO SCROLL ----------
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // ---------- HEADER ----------
            SliverToBoxAdapter(
              child: Container(
                alignment: Alignment.topLeft,
                margin: const EdgeInsets.only(top: 80, left: 30),
                height: 90,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SvgPicture.asset(
                        "assets/images/sufra_logo.svg",
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Spacer(),
                    Expanded(
                      child: CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // ---------- SEARCH ----------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Search for food",
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(20)),

            // ---------- CATEGORIES ----------
            SliverToBoxAdapter(
              child: SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategoryIndex = index;
                          currentPage = 1;
                        });
                        changePage(1);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: selectedCategoryIndex == index
                              ? AppColors.primaryColor
                              : AppColors.cardBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: CustomText(
                          text: categories[index],
                            fontWeight: FontWeight.bold,
                            color: selectedCategoryIndex == index
                                ? AppColors.secondaryColor
                                : Colors.grey,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(20)),

            // ---------- GRID ----------
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: .8,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final itemIndex = paginatedItems[index];
                  return CardItem(
                    imagePath: "assets/images/food_placeholder.png",
                    title: "Burger ${itemIndex + 1}",
                    subtitle: "With cheese and lettuce",
                    rating: 4.5,
                  );
                }, childCount: paginatedItems.length),
              ),
            ),

            // ---------- PAGINATION BAR ----------
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // BACK
                    IconButton(
                      onPressed: currentPage > 1
                          ? () => changePage(currentPage - 1)
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),

                    // PAGE NUMBERS
                    ...List.generate(totalPages, (index) {
                      final page = index + 1;
                      return GestureDetector(
                        onTap: () => changePage(page),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: currentPage == page
                                ? AppColors.primaryColor
                                : AppColors.cardBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            page.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: currentPage == page
                                  ? AppColors.secondaryColor
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      );
                    }),

                    // NEXT
                    IconButton(
                      onPressed: currentPage < totalPages
                          ? () => changePage(currentPage + 1)
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: Gap(80)),
          ],
        ),
      ),
    );
  }
}

// SliverToBoxAdapter(
// child: Container(
// alignment: Alignment.topLeft,
// margin: const EdgeInsets.only(top: 80,right: 40),
// height: 130,
// child: Row(
// mainAxisAlignment: MainAxisAlignment.spaceBetween,
// children: [
// Expanded(
// child: SizedBox(
// height: 100,
// child: SvgPicture.asset(
// "assets/images/sufra_logo.svg",
// color: AppColors.primaryColor,
// ),
// ),
// ),
// const CircleAvatar(
// radius: 35,
// backgroundColor: Colors.green,
// ),
// ],
// ),
// ),
// ),
