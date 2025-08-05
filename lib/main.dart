import 'package:clothstore/pages/cartpage/viewmodel/cartdata_model.dart';
import 'package:clothstore/pages/detailpage/viewmodel/productdetail_model.dart';
import 'package:clothstore/pages/homepage/viewmodel/gendercollection_model.dart';
import 'package:clothstore/pages/homepage/viewmodel/newcollection_model.dart';
import 'package:clothstore/pages/homepage/views/screens/homepage.dart';
// import 'package:clothstore/pages/searchpage/views/screens/search_page.dart'
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewCollectionModel()),
        ChangeNotifierProvider(create: (_) => GenderCollectionModel()),
        ChangeNotifierProvider(create: (_) => ProductdetailModel()),
        ChangeNotifierProvider(create: (_) => CartDataModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RootsApp',
      // theme: AppTheme.theme,
      home: HomePage(),
    );
  }
}
