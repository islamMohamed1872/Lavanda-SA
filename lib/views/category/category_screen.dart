import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavanda/controllers/category/category_cubit.dart';
import 'package:lavanda/controllers/category/category_states.dart';
import 'package:lavanda/views/category/widgets/category_appbar.dart';
import 'package:lavanda/views/home/components/categories_component.dart';
import 'package:lavanda/views/home/widgets/home_category_item.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryStates>(
      builder: (context, state) {
        final cubit = CategoryCubit.get(context);

        return Column(
          children: [
            CategoryAppbar(isBack: false),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: cubit.filteredCategories.length,
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,          // 👈 3 per row
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75.h,     // adjust height ratio
                ),
                itemBuilder: (context, index) {
                  final item = cubit.filteredCategories[index];
                  return HomeCategoryItem(
                    image: item.imageUrl ?? '',
                    name: item.name,
                    width: null,
                    id: item.id,
                    index: index,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
