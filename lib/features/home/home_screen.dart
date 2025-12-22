// lib/features/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_10/core/theme/app_colors.dart';
import 'package:project_10/core/theme/app_text_styles.dart';
import 'package:project_10/features/favourite/favourite_screen.dart';
import 'package:project_10/features/home/cubit/logic.dart';
import 'package:project_10/features/home/cubit/stata.dart';
import 'package:project_10/features/home/widgets/custome_category_button.dart';
import 'package:project_10/features/home/widgets/custome_food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = const ['Breakfast', 'Lunch', 'Dinner'];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Row(
              children: const [
                Icon(
                  Icons.wb_sunny_outlined,
                  size: 35,
                  color: AppColors.accent,
                ),
                Text(
                  " Good Morning",
                  style: TextStyle(
                    color: AppColors.bodyText,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Icon(Icons.shopping_cart),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                const Text("Category", style: AppTextStyles.sectionTitle),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return FavouriteScreen();
                        },
                      ),
                    );
                  },
                  child: const Text(
                    "See All",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedIndex == index;
                  return CustomeCategoryButton(
                    text: categories[index],
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      context.read<HomeCubit>().getMealsByCategory(
                        categories[index],
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is HomeInitial) {
                  context.read<HomeCubit>().getMeals();
                }
                if (state is HomeError) {
                  return Center(child: Text(state.error));
                }
                if (state is HomeDataLaoded) {
                  final meals = state.meals;

                  final filteredMeals =
                      context.read<HomeCubit>().filterdMeals.isNotEmpty
                      ? context.read<HomeCubit>().filterdMeals
                      : meals;
                  return Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 3 / 4,
                          ),
                      itemCount: filteredMeals.length,
                      itemBuilder: (context, index) {
                        final meals = filteredMeals[index];

                        return CustomeFoodCard(
                          imageUrl: meals.image,
                          title: meals.name,
                          kcal: meals.calories,
                          time: '5',
                        );
                      },
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
