import 'package:flutter/material.dart';

import '../utils/dummy_data.dart';
import '/widgets/category_item.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
       GridView(
        padding: const EdgeInsets.all(25),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200.0,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 20.0,
            mainAxisSpacing: 20.0),
        children: DUMMY_CATEGORIES
            .map((item) => CategoryItem(
                  color: item.color,
                  title: item.title,
                  id: item.id,
                ))
            .toList(),
      
    );
  }
}
