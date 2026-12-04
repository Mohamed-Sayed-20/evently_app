import 'package:evently_app/providers/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/size_utils.dart';
import '../../../../../../model/category.dart';
import '../../widget/category_item.dart';

class EventsListSection extends StatelessWidget {
  EventsListSection({super.key});

  List<Category> categoryList = Category.getAllCategories();
  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var provider = Provider.of<HomeProvider>(context);

    return DefaultTabController(
      length: categoryList.length,
      child: TabBar(
        isScrollable: true,
        onTap: provider.changeTapIndex,
        labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
        tabAlignment: TabAlignment.start,
        dividerColor: AppColors.transparentColor,
        indicatorColor: AppColors.transparentColor,
        tabs: categoryList.map((category) {
          return CategoryItem(
            category: category,
            isSelected: provider.tabIndex == categoryList.indexOf(category),
          );
        }).toList(),
      ),
    );
  }
}
