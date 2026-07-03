import 'package:flutter/foundation.dart';
import 'package:scrapper_app/model/item.model.dart';
import 'package:scrapper_app/services/api.service.dart';
import 'package:scrapper_app/services/data_parser.service.dart';
import '../consts/consts.dart';

class MarketController extends ChangeNotifier {
  final ApiService _apiService;
  final DataParser _dataParser;

  MarketController(this._apiService, this._dataParser);

  List<Item> _items = [];
  bool _isLoading = false;
  String? _error;

  List<Item> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchItems({bool force = false}) async {
    if (_items.isNotEmpty && !force) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final elements = await _apiService.getData('$mainUrl/ceny-rolnicze/warzywa/');
      _items = elements.map((el) => _dataParser.toItem(el)).toList();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
