import '../data/products.dart';

class BillingService {

  String normalizeText(String text) {

    text = text.toLowerCase();

    Map<String, String> replacements = {

      "to": "2",
      "too": "2",
      "tu": "2",

      "one": "1",
      "ek": "1",

      "do": "2",

      "teen": "3",

      "cheeni": "chini",
      "sugar": "chini",

      "milk": "dudh",
    };

    replacements.forEach((key, value) {

      text = text.replaceAll(key, value);

    });

    return text;
  }

  List<Map<String, dynamic>> parseMultipleItems(
      String text) {

    text = normalizeText(text);

    List<String> words = text.split(" ");

    List<Map<String, dynamic>> items = [];

    double currentQuantity = 1;

    for (String word in words) {

      double? number =
          double.tryParse(word);

      if (number != null) {
        currentQuantity = number;
      }

      if (productPrices.containsKey(word)) {

        double price =
            productPrices[word]!;

        double total =
            price * currentQuantity;

        items.add({

          "product": word,

          "quantity": currentQuantity,

          "price": price,

          "total": total,
        });

        currentQuantity = 1;
      }
    }

    return items;
  }
}