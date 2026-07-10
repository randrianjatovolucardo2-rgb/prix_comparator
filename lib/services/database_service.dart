import '../models/product.dart';
import '../models/supermarket.dart';
import '../models/price.dart';

class DatabaseService {
  final List<Product> _products = [
    Product(
        id: '1', barcode: '54491472', name: 'Coca-Cola', brand: 'Coca-Cola'),
    Product(id: '2', barcode: '90377884', name: 'Fanta', brand: 'Coca-Cola'),
    Product(
        id: '3', barcode: '9501046019700', name: 'Cristalline', brand: 'Star'),
    Product(id: '4', barcode: '9501046010103', name: 'THB', brand: 'Star'),
    Product(id: '5', barcode: '9501046019205', name: 'Eau Vive', brand: 'Star'),
    Product(
        id: '6',
        barcode: '9501046001095',
        name: 'Bonbon Anglais',
        brand: 'Star'),
    Product(
        id: '7',
        barcode: '616110541255',
        name: 'Miam Miam',
        brand: 'Miam Miam'),
    Product(id: '8', barcode: '9501046010332', name: 'Queens', brand: 'Star'),
    Product(
        id: '9', barcode: '9501100003065', name: 'Beaufort', brand: 'Beaufort'),
    Product(
        id: '10',
        barcode: '9501046015337',
        name: 'Gold Blanche',
        brand: 'Star'),
    Product(
        id: '11',
        barcode: '9501100430007',
        name: 'Socolait',
        brand: 'Socolait'),
    Product(
        id: '12',
        barcode: '3760315150100',
        name: 'Mosquito France',
        brand: 'Mosquito'),
    Product(
        id: '13',
        barcode: '6091303399094',
        name: 'Extra Propre',
        brand: 'Extra Propre'),
    Product(
        id: '14',
        barcode: '8998866100748',
        name: 'Ciptadent',
        brand: 'Ciptadent'),
    Product(id: '15', barcode: '6091314951755', name: 'Impec', brand: 'Impec'),
    Product(id: '16', barcode: '9501100337160', name: 'The Taf', brand: 'Taf'),
    Product(
        id: '17',
        barcode: '6091306301230',
        name: 'Hina Huile de Soja',
        brand: 'Hina'),
  ];

  final List<Supermarket> _supermarkets = [
    Supermarket(id: '1', name: 'Shoprite', location: 'Antananarivo'),
    Supermarket(id: '2', name: 'Score', location: 'Antananarivo'),
    Supermarket(id: '3', name: 'Leader Price', location: 'Antananarivo'),
  ];

  final List<Price> _prices = [
    // Coca-Cola
    Price(
        id: '1',
        productId: '1',
        supermarketId: '1',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '2',
        productId: '1',
        supermarketId: '2',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '3',
        productId: '1',
        supermarketId: '3',
        price: 1500,
        updatedAt: DateTime.now()),
    // Fanta
    Price(
        id: '4',
        productId: '2',
        supermarketId: '1',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '5',
        productId: '2',
        supermarketId: '2',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '6',
        productId: '2',
        supermarketId: '3',
        price: 1500,
        updatedAt: DateTime.now()),
    // Cristalline
    Price(
        id: '7',
        productId: '3',
        supermarketId: '1',
        price: 2000,
        updatedAt: DateTime.now()),
    Price(
        id: '8',
        productId: '3',
        supermarketId: '2',
        price: 1800,
        updatedAt: DateTime.now()),
    Price(
        id: '9',
        productId: '3',
        supermarketId: '3',
        price: 2000,
        updatedAt: DateTime.now()),
    // THB
    Price(
        id: '10',
        productId: '4',
        supermarketId: '1',
        price: 2500,
        updatedAt: DateTime.now()),
    Price(
        id: '11',
        productId: '4',
        supermarketId: '2',
        price: 2400,
        updatedAt: DateTime.now()),
    Price(
        id: '12',
        productId: '4',
        supermarketId: '3',
        price: 2500,
        updatedAt: DateTime.now()),
    // Eau Vive
    Price(
        id: '13',
        productId: '5',
        supermarketId: '1',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '14',
        productId: '5',
        supermarketId: '2',
        price: 1600,
        updatedAt: DateTime.now()),
    Price(
        id: '15',
        productId: '5',
        supermarketId: '3',
        price: 1500,
        updatedAt: DateTime.now()),
    // Bonbon Anglais
    Price(
        id: '16',
        productId: '6',
        supermarketId: '1',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '17',
        productId: '6',
        supermarketId: '2',
        price: 1500,
        updatedAt: DateTime.now()),
    Price(
        id: '18',
        productId: '6',
        supermarketId: '3',
        price: 1500,
        updatedAt: DateTime.now()),
    // Miam Miam
    Price(
        id: '19',
        productId: '7',
        supermarketId: '1',
        price: 400,
        updatedAt: DateTime.now()),
    Price(
        id: '20',
        productId: '7',
        supermarketId: '2',
        price: 500,
        updatedAt: DateTime.now()),
    Price(
        id: '21',
        productId: '7',
        supermarketId: '3',
        price: 400,
        updatedAt: DateTime.now()),
    // Queens
    Price(
        id: '22',
        productId: '8',
        supermarketId: '1',
        price: 2500,
        updatedAt: DateTime.now()),
    Price(
        id: '23',
        productId: '8',
        supermarketId: '2',
        price: 2800,
        updatedAt: DateTime.now()),
    Price(
        id: '24',
        productId: '8',
        supermarketId: '3',
        price: 2800,
        updatedAt: DateTime.now()),
    // Beaufort
    Price(
        id: '25',
        productId: '9',
        supermarketId: '1',
        price: 3000,
        updatedAt: DateTime.now()),
    Price(
        id: '26',
        productId: '9',
        supermarketId: '2',
        price: 2800,
        updatedAt: DateTime.now()),
    Price(
        id: '27',
        productId: '9',
        supermarketId: '3',
        price: 3000,
        updatedAt: DateTime.now()),
    // Gold Blanche
    Price(
        id: '28',
        productId: '10',
        supermarketId: '1',
        price: 3000,
        updatedAt: DateTime.now()),
    Price(
        id: '29',
        productId: '10',
        supermarketId: '2',
        price: 3000,
        updatedAt: DateTime.now()),
    Price(
        id: '30',
        productId: '10',
        supermarketId: '3',
        price: 3000,
        updatedAt: DateTime.now()),
    // Socolait
    Price(
        id: '31',
        productId: '11',
        supermarketId: '1',
        price: 6700,
        updatedAt: DateTime.now()),
    Price(
        id: '32',
        productId: '11',
        supermarketId: '2',
        price: 7000,
        updatedAt: DateTime.now()),
    Price(
        id: '33',
        productId: '11',
        supermarketId: '3',
        price: 7000,
        updatedAt: DateTime.now()),
    // Mosquito France
    Price(
        id: '34',
        productId: '12',
        supermarketId: '1',
        price: 2000,
        updatedAt: DateTime.now()),
    Price(
        id: '35',
        productId: '12',
        supermarketId: '2',
        price: 2200,
        updatedAt: DateTime.now()),
    Price(
        id: '36',
        productId: '12',
        supermarketId: '3',
        price: 2300,
        updatedAt: DateTime.now()),
    // Extra Propre
    Price(
        id: '37',
        productId: '13',
        supermarketId: '1',
        price: 250,
        updatedAt: DateTime.now()),
    Price(
        id: '38',
        productId: '13',
        supermarketId: '2',
        price: 300,
        updatedAt: DateTime.now()),
    Price(
        id: '39',
        productId: '13',
        supermarketId: '3',
        price: 300,
        updatedAt: DateTime.now()),
    // Ciptadent
    Price(
        id: '40',
        productId: '14',
        supermarketId: '1',
        price: 2000,
        updatedAt: DateTime.now()),
    Price(
        id: '41',
        productId: '14',
        supermarketId: '2',
        price: 1800,
        updatedAt: DateTime.now()),
    Price(
        id: '42',
        productId: '14',
        supermarketId: '3',
        price: 2000,
        updatedAt: DateTime.now()),
    // Impec
    Price(
        id: '43',
        productId: '15',
        supermarketId: '1',
        price: 4000,
        updatedAt: DateTime.now()),
    Price(
        id: '44',
        productId: '15',
        supermarketId: '2',
        price: 4000,
        updatedAt: DateTime.now()),
    Price(
        id: '45',
        productId: '15',
        supermarketId: '3',
        price: 3800,
        updatedAt: DateTime.now()),
    // The Taf
    Price(
        id: '46',
        productId: '16',
        supermarketId: '1',
        price: 800,
        updatedAt: DateTime.now()),
    Price(
        id: '47',
        productId: '16',
        supermarketId: '2',
        price: 700,
        updatedAt: DateTime.now()),
    Price(
        id: '48',
        productId: '16',
        supermarketId: '3',
        price: 800,
        updatedAt: DateTime.now()),
    // Hina Huile de Soja
    Price(
        id: '49',
        productId: '17',
        supermarketId: '1',
        price: 11000,
        updatedAt: DateTime.now()),
    Price(
        id: '50',
        productId: '17',
        supermarketId: '2',
        price: 10000,
        updatedAt: DateTime.now()),
    Price(
        id: '51',
        productId: '17',
        supermarketId: '3',
        price: 10000,
        updatedAt: DateTime.now()),
  ];

  Product? getProductByBarcode(String barcode) {
    try {
      return _products.firstWhere((p) => p.barcode == barcode);
    } catch (e) {
      return null;
    }
  }

  List<Map<String, dynamic>> getPricesForProduct(String productId) {
    List<Map<String, dynamic>> result = [];
    for (var price in _prices) {
      if (price.productId == productId) {
        var supermarket =
            _supermarkets.firstWhere((s) => s.id == price.supermarketId);
        result.add({'supermarket': supermarket, 'price': price});
      }
    }
    result.sort((a, b) =>
        (a['price'] as Price).price.compareTo((b['price'] as Price).price));
    return result;
  }
}
