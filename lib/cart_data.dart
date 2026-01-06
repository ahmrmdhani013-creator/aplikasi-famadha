class CartData {
  static final List<Map<String, dynamic>> items = [];

  static void addItem(Map<String, dynamic> product) {
    final index =
        items.indexWhere((item) => item["name"] == product["name"]);

    if (index >= 0) {
      items[index]["qty"] += product["qty"];
    } else {
      items.add({
        "name": product["name"],
        "price": product["price"],
        "qty": product["qty"],
        "image": product["image"],
        "desc": product["desc"],
      });
    }
  }

  static void removeItem(int index) {
    items.removeAt(index);
  }

  static int get totalPrice {
    int total = 0;
    for (var item in items) {
      total += (item["price"] as int) * (item["qty"] as int);
    }
    return total;
  }

  static void clear() {
    items.clear();
  }
}
