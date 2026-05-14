import 'dart:io';
import 'package:hotel/hotel.dart';

void runMenu(HotelDatabase db) {
  final userRepo = UserRepository(db.sqlite);
  final categoryRepo = CategoryRepository(db.sqlite);
  final productRepo = ProductRepository(db.sqlite);
  final cartRepo = CartRepository(db.sqlite);
  final cartItemRepo = CartItemRepository(db.sqlite);
  final orderRepo = OrderRepository(db.sqlite);
  final orderItemRepo = OrderItemRepository(db.sqlite);

  while (true) {
    stdout.writeln('''
ОТЕЛЬ
1 — список пользователей
2 — добавить пользователя
3 — удалить пользователя по id
4 — список категорий
5 — добавить категорию
6 — удалить категорию по id
7 — список товаров
8 — добавить товар
9 — удалить товар по id
10 — список корзин
11 — добавить корзину
12 — удалить корзину по id
13 — добавить товар в корзину
14 — удалить товар из корзины
15 — список заказов
16 — оформить заказ из корзины
17 — показать всё из базы
0 — выход
Выберите пункт:''');

    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1':
        _printUsers(userRepo);
        break;
      case '2':
        _addUser(userRepo);
        break;
      case '3':
        _deleteUser(userRepo);
        break;
      case '4':
        _printCategories(categoryRepo);
        break;
      case '5':
        _addCategory(categoryRepo);
        break;
      case '6':
        _deleteCategory(categoryRepo);
        break;
      case '7':
        _printProducts(productRepo, categoryRepo);
        break;
      case '8':
        _addProduct(productRepo, categoryRepo);
        break;
      case '9':
        _deleteProduct(productRepo);
        break;
      case '10':
        _printCarts(cartRepo);
        break;
      case '11':
        _addCart(cartRepo, userRepo);
        break;
      case '12':
        _deleteCart(cartRepo);
        break;
      case '13':
        _addCartItem(cartItemRepo, cartRepo, productRepo);
        break;
      case '14':
        _deleteCartItem(cartItemRepo);
        break;
      case '15':
        _printOrders(orderRepo, orderItemRepo, productRepo);
        break;
      case '16':
        _createOrder(orderRepo, orderItemRepo, cartRepo, cartItemRepo, productRepo);
        break;
      case '17':
        _printAllFromDb(userRepo, categoryRepo, productRepo, cartRepo, cartItemRepo, orderRepo, orderItemRepo);
        break;
      case '0':
        stdout.writeln('До свидания.');
        return;
      default:
        stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln();
  }
}

void _printUsers(UserRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) {
    stdout.writeln('Пользователей нет.');
    return;
  }
  for (final u in list) {
    stdout.writeln('id: ${u.id} | ${u.name} | ${u.email}');
  }
}

void _addUser(UserRepository repo) {
  final id = _read('id пользователя: ');
  final name = _read('имя: ');
  final email = _read('email: ');

  repo.insert(User(id: id, name: name, email: email));
  stdout.writeln('Пользователь сохранён.');
}

void _deleteUser(UserRepository repo) {
  final id = _read('id пользователя для удаления: ');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printCategories(CategoryRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) {
    stdout.writeln('Категорий нет.');
    return;
  }
  for (final c in list) {
    stdout.writeln('id: ${c.id} | ${c.title} | ${c.description}');
  }
}

void _addCategory(CategoryRepository repo) {
  final id = _read('id категории: ');
  final title = _read('название: ');
  final description = _read('описание: ');

  repo.insert(Category(id: id, title: title, description: description));
  stdout.writeln('Категория сохранена.');
}

void _deleteCategory(CategoryRepository repo) {
  final id = _read('id категории для удаления: ');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printProducts(ProductRepository productRepo, CategoryRepository categoryRepo) {
  final list = productRepo.getAll();
  if (list.isEmpty) {
    stdout.writeln('Товаров нет.');
    return;
  }
  stdout.writeln('Доступные категории:');
  _printCategories(categoryRepo);
  for (final p in list) {
    stdout.writeln('id: ${p.id} | ${p.title} | ${p.price} ₽ | categoryId: ${p.categoryId}');
  }
}

void _addProduct(ProductRepository productRepo, CategoryRepository categoryRepo) {
  final id = _read('id товара: ');
  final title = _read('название: ');
  final price = double.parse(_read('цена: ').replaceAll(',', '.'));
  final categoryId = _read('id категории: ');

  productRepo.insert(Product(id: id, title: title, price: price, categoryId: categoryId));
  stdout.writeln('Товар сохранён.');
}

void _deleteProduct(ProductRepository repo) {
  final id = _read('id товара для удаления: ');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printCarts(CartRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) {
    stdout.writeln('Корзин нет.');
    return;
  }
  for (final c in list) {
    stdout.writeln('id: ${c.id} | userId: ${c.userId}');
  }
}

void _addCart(CartRepository cartRepo, UserRepository userRepo) {
  final id = _read('id корзины: ');
  stdout.writeln('Доступные пользователи:');
  _printUsers(userRepo);
  final userId = _read('id пользователя: ');

  cartRepo.insert(Cart(id: id, userId: userId));
  stdout.writeln('Корзина создана.');
}

void _deleteCart(CartRepository repo) {
  final id = _read('id корзины для удаления: ');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addCartItem(CartItemRepository cartItemRepo, CartRepository cartRepo, ProductRepository productRepo) {
  final cartId = _read('id корзины: ');
  
  stdout.writeln('Доступные товары:');
  final products = productRepo.getAll();
  for (final p in products) {
    stdout.writeln('id: ${p.id} | ${p.title} | ${p.price} ₽');
  }
  
  final productId = _read('id товара: ');
  final quantity = int.parse(_read('количество: '));
  final itemId = '${cartId}_$productId';

  cartItemRepo.insert(CartItem(id: itemId, cartId: cartId, productId: productId, quantity: quantity));
  stdout.writeln('Товар добавлен в корзину.');
}

void _deleteCartItem(CartItemRepository repo) {
  final id = _read('id элемента корзины для удаления: ');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _printOrders(OrderRepository orderRepo, OrderItemRepository orderItemRepo, ProductRepository productRepo) {
  final list = orderRepo.getAll();
  if (list.isEmpty) {
    stdout.writeln('Заказов нет.');
    return;
  }
  for (final o in list) {
    stdout.writeln('id: ${o.id} | userId: ${o.userId} | ${o.createdAt.toLocal()} | status: ${o.status}');
    final items = orderItemRepo.getByOrderId(o.id);
    for (final item in items) {
      final product = productRepo.getById(item.productId);
      final productName = product?.title ?? 'Неизвестный';
      stdout.writeln('  - $productName | ${item.quantity} шт x ${item.priceAtOrder} ₽');
    }
  }
}

void _createOrder(OrderRepository orderRepo, OrderItemRepository orderItemRepo, 
    CartRepository cartRepo, CartItemRepository cartItemRepo, ProductRepository productRepo) {
  
  final cartId = _read('id корзины для оформления: ');
  final cart = cartRepo.getById(cartId);
  if (cart == null) {
    stdout.writeln('Корзина не найдена.');
    return;
  }

  final items = cartItemRepo.getByCartId(cartId);
  if (items.isEmpty) {
    stdout.writeln('Корзина пуста. Нельзя создать заказ.');
    return;
  }

  final orderId = _read('id нового заказа: ');
  final now = DateTime.now();

  final order = Order(
    id: orderId,
    userId: cart.userId,
    createdAt: now,
    status: 'new',
  );
  orderRepo.insert(order);

  for (final item in items) {
    final product = productRepo.getById(item.productId);
    if (product == null) {
      stdout.writeln('Товар ${item.productId} не найден.');
      continue;
    }
    final orderItem = OrderItem(
      id: '${orderId}_${item.productId}',
      orderId: orderId,
      productId: item.productId,
      quantity: item.quantity,
      priceAtOrder: product.price,
    );
    orderItemRepo.insert(orderItem);
  }

  cartItemRepo.clearCart(cartId);
  stdout.writeln('Заказ создан.');
}

void _printAllFromDb(
  UserRepository userRepo,
  CategoryRepository categoryRepo,
  ProductRepository productRepo,
  CartRepository cartRepo,
  CartItemRepository cartItemRepo,
  OrderRepository orderRepo,
  OrderItemRepository orderItemRepo,
) {
  stdout.writeln('\nПОЛЬЗОВАТЕЛИ');
  _printUsers(userRepo);
  stdout.writeln('\nКАТЕГОРИИ');
  _printCategories(categoryRepo);
  stdout.writeln('\nТОВАРЫ');
  final products = productRepo.getAll();
  if (products.isEmpty) {
    stdout.writeln('Товаров нет.');
  } else {
    for (final p in products) {
      stdout.writeln('id: ${p.id} | ${p.title} | ${p.price} ₽ | categoryId: ${p.categoryId}');
    }
  }
  stdout.writeln('\nКОРЗИНЫ');
  _printCarts(cartRepo);
  stdout.writeln('\nЭЛЕМЕНТЫ КОРЗИН');
  final cartItems = cartItemRepo.getAll();
  if (cartItems.isEmpty) {
    stdout.writeln('Нет элементов корзин.');
  } else {
    for (final i in cartItems) {
      stdout.writeln('id: ${i.id} | cartId: ${i.cartId} | productId: ${i.productId} | qty: ${i.quantity}');
    }
  }
  stdout.writeln('\nЗАКАЗЫ');
  _printOrders(orderRepo, orderItemRepo, productRepo);
}

String _read(String label) {
  stdout.write(label);
  return stdin.readLineSync()?.trim() ?? '';
}