import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:scrapper_app/consts/consts.dart';
import 'package:scrapper_app/services/api.service.dart';
import 'package:scrapper_app/services/data_parser.service.dart';
import 'theme/theme.dart';
import 'screens/list.screen.dart';
import 'package:http/http.dart' as http;
import 'package:html/dom.dart' as dom;

final getIt = GetIt.instance;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  getIt.registerSingleton<ApiService>(ApiService());
  getIt.registerSingleton<DataParser>(DataParser());
  runApp(const WarzywaApp());
}

class WarzywaApp extends StatelessWidget {
  const WarzywaApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warzywa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const _Home(),
    );
  }
}

class _Home extends StatefulWidget {
  const _Home();

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> {
  List<dom.Element> items = [];
  bool itemsLoaded = false;

  Future<List<dom.Element>> fetchData() async {
    try {
      final rows = await getIt.get<ApiService>().getData('$mainUrl/ceny-rolnicze/warzywa/');

      return rows;
    } catch (e) {
      print(e.toString());
    }
    return [];
  }


  @override
  Widget build(BuildContext context) {

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!itemsLoaded) {
        final data = await fetchData();
        setState(() {
          items = data;
          itemsLoaded = true;
        });
      }
    },);
    return Scaffold(
      body: ListScreen(items: items),);
  }
}
