import 'package:app_web/controllers/subcategory_contriller.dart';
import 'package:app_web/models/subcategory.dart';
import 'package:flutter/material.dart';

class SubcategoryWidget extends StatefulWidget {
  SubcategoryWidget({Key? key}) : super(key: key);

  @override
  _SubcategoryWidgetState createState() => _SubcategoryWidgetState();
}

class _SubcategoryWidgetState extends State<SubcategoryWidget> {
  late Future<List<Subcategory>> futureSubcategories;
  @override
  void initState() {
    super.initState();
    futureSubcategories = SubcategoryController().loadSubCategories();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Subcategory>>(
      future: futureSubcategories,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No subcategories found'));
        } else {
          final subcategories = snapshot.data!;
          return SizedBox(
            height: 400, // 限制 GridView 的高度
            child: GridView.builder(
              itemCount: subcategories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                mainAxisSpacing: 8.0,
                crossAxisSpacing: 8.0,
              ),
              itemBuilder: (context, index) {
                final subcategory = subcategories[index];
                return Column(
                  children: [
                    Image.network(width: 100, height: 100, subcategory.image),
                    Text(subcategory.subcategoryName),
                  ],
                );
              },
            ),
          );
        }
      },
    );
  }
}
