class CustomerProduct {
  String name = 'Беспроводные наушники';
  double price = 24990.0;
  double rating = 4.8;
  bool inStock = true;
  String description = 'Лёгкие наушники с шумоподавлением';

  void openCard() {
    print('Покупатель открыл карточку товара "$name" ($price ₸, рейтинг $rating).');
  }

  void addToCart() {
    print('Товар "$name" добавлен в корзину.');
  }

  void buy() {
    print('Покупатель оплатил товар "$name".');
  }
}

class WarehouseProduct {
  String sku = 'SKU-8841';
  int stockQuantity = 35;
  double weightKg = 0.45;
  String cell = 'A-12-03';

  void receiveStock(int amount) {
    stockQuantity += amount;
    print('Склад принял $amount шт. ($sku) в ячейку $cell. Остаток: $stockQuantity.');
  }

  void writeOff(int amount) {
    if (stockQuantity >= amount) {
      stockQuantity -= amount;
      print('Склад списал $amount шт. ($sku). Остаток: $stockQuantity.');
    }
  }

  void checkInventory() {
    print('Склад: артикул $sku, ячейка $cell, остаток $stockQuantity шт., вес $weightKg кг.');
  }
}

class AccountingProduct {
  String accountingCode = 'ACC-8841';
  double costPrice = 15000.0;
  double salePrice = 24990.0;
  double vatRate = 12.0;

  void recordSale() {
    print('Бухгалтерия провела продажу по коду $accountingCode на сумму $salePrice ₸ (НДС $vatRate%).');
  }

  void writeOffCost() {
    print('Бухгалтерия списала себестоимость: $costPrice ₸ по коду $accountingCode.');
  }

  void showSummary() {
    print('Учёт $accountingCode: себестоимость $costPrice ₸, продажа $salePrice ₸, НДС $vatRate%.');
  }
}

void main() {
  var buyerView = CustomerProduct();
  buyerView.openCard();
  buyerView.addToCart();
  buyerView.buy();

  var warehouseView = WarehouseProduct();
  warehouseView.checkInventory();
  warehouseView.receiveStock(10);
  warehouseView.writeOff(1);

  var accountingView = AccountingProduct();
  accountingView.recordSale();
  accountingView.writeOffCost();
  accountingView.showSummary();
}