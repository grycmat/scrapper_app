import 'package:http/http.dart' as http;
import 'package:html/dom.dart' as dom;
import 'package:injectable/injectable.dart';

@injectable
class ApiService {
  Future<List<dom.Element>> getData(String url) async {
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final body = dom.Document.html(response.body);
    final rows = body.getElementsByTagName('tbody')[0].getElementsByTagName('tr');

    return rows;
  }
}