import 'package:html/dom.dart' as dom;
import 'package:injectable/injectable.dart';
import 'package:scrapper_app/model/item.model.dart';

@injectable
class DataParser {
  Item toItem(dom.Element item) {
    final cells = item.getElementsByTagName('td');
    final link = cells[0].getElementsByTagName('a')[0];
    final url = link.attributes['href'].toString();
    final name = link.innerHtml;
    final image = name;
    final date = cells[1].innerHtml;
    final minPrice = cells[2].innerHtml;
    final maxPrice = cells[3].innerHtml;
    final price = cells[4].innerHtml;
    final quantity = cells[5].innerHtml;
    return Item(
      date: date,
      image: image,
      maxPrice: maxPrice,
      minPrice: minPrice,
      name: name,
      price: price,
      quantity: quantity,
      url: url
    );
  }
}