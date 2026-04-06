import 'package:tesp_app/models/grocery_category.dart';
import 'package:tesp_app/models/grocery_product.dart';

const vegetables = <GroceryProduct>[
  GroceryProduct(
    id: 'lettuce',
    name: 'Boston Lettuce',
    price: 1.10,
    unit: 'piece',
    country: 'Spain',
    imageUrl:
    'https://images.unsplash.com/photo-1622205313162-be1d5712a43d?w=800',
    description:
    'Lettuce is an annual plant of the daisy family. It is most often grown as a leaf vegetable and used for salads, sandwiches and wraps.',
    tags: ['Cabbage', 'Lettuce'],
  ),
  GroceryProduct(
    id: 'purple_cauliflower',
    name: 'Purple Cauliflower',
    price: 1.85,
    unit: 'kg',
    country: 'Portugal',
    imageUrl:
    'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=800',
    description:
    'Fresh purple cauliflower with a delicate texture, ideal for salads, steaming and roasting.',
    tags: ['Cauliflower'],
  ),
  GroceryProduct(
    id: 'savoy_cabbage',
    name: 'Savoy Cabbage',
    price: 1.45,
    unit: 'kg',
    country: 'Netherlands',
    imageUrl:
    'https://images.unsplash.com/photo-1615485925873-7ecbbe90fbe8?w=800',
    description:
    'Savoy cabbage has crinkled leaves and a mild sweet flavor that works well in soups and stir fry.',
    tags: ['Cabbage'],
  ),
];

const fruits = <GroceryProduct>[
  GroceryProduct(
    id: 'apple',
    name: 'Red Apple',
    price: 2.10,
    unit: 'kg',
    country: 'France',
    imageUrl:
    'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=800',
    description: 'Sweet and juicy apples for daily snacks.',
    tags: ['Apple', 'Fresh'],
  ),
  GroceryProduct(
    id: 'banana',
    name: 'Banana',
    price: 1.60,
    unit: 'kg',
    country: 'Ecuador',
    imageUrl:
    'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=800',
    description: 'Fresh bananas rich in potassium and natural sweetness.',
    tags: ['Banana'],
  ),
];

const bread = <GroceryProduct>[
  GroceryProduct(
    id: 'bread_loaf',
    name: 'Bread Loaf',
    price: 1.90,
    unit: 'piece',
    country: 'Germany',
    imageUrl:
    'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800',
    description: 'Soft fresh bread loaf, perfect for breakfast.',
    tags: ['Bread'],
  ),
];

const sweets = <GroceryProduct>[
  GroceryProduct(
    id: 'donut',
    name: 'Chocolate Donut',
    price: 1.20,
    unit: 'piece',
    country: 'Belgium',
    imageUrl:
    'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=800',
    description: 'Soft donut topped with sweet chocolate glaze.',
    tags: ['Sweet', 'Dessert'],
  ),
];

const allProducts = <GroceryProduct>[
  ...vegetables,
  ...fruits,
  ...bread,
  ...sweets,
];

const categories = <GroceryCategory>[
  GroceryCategory(
    id: 'vegetables',
    name: 'Vegetables',
    count: 3,
    imageUrl:
    'https://images.unsplash.com/photo-1566385101042-1a0aa0c1268c?w=800',
  ),
  GroceryCategory(
    id: 'fruits',
    name: 'Fruits',
    count: 2,
    imageUrl:
    'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?w=800',
  ),
  GroceryCategory(
    id: 'bread',
    name: 'Bread',
    count: 1,
    imageUrl:
    'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800',
  ),
  GroceryCategory(
    id: 'sweets',
    name: 'Sweets',
    count: 1,
    imageUrl:
    'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=800',
  ),
];

List<GroceryProduct> getProductsByCategory(String id) {
  switch (id) {
    case 'vegetables':
      return vegetables;
    case 'fruits':
      return fruits;
    case 'bread':
      return bread;
    case 'sweets':
      return sweets;
    default:
      return const [];
  }
}