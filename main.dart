abstract class Animal {
  void makeSound();
}

class Dog implements Animal {
  @override
  void makeSound() => print('Woof!');
}

class Cat implements Animal {
  @override
  void makeSound() => print('Meow!');
}

class DynamicBox {
  dynamic data;
  DynamicBox(this.data);
}

class GenericBox<T> {
  T data;
  GenericBox(this.data);
}

class ValueBox<T> {
  T? _value;
  ValueBox(this._value);

  T? get value => _value;

  void setValue(T value) {
    _value = value;
  }
}

class MyClass<T> {
  T data;
  MyClass(this.data);

  T getData() => data;
}

T genericFunction<T>(T value) => value;

T inferenceFunction<T>(T value) => value;

class Pair<K, V> {
  K key;
  V value;

  Pair(this.key, this.value);

  void printPair() {
    print('Key: $key, Value: $value');
  }
}

String combine<T, U>(T value1, U value2) {
  return '$value1, $value2';
}

class NumberBox<T extends num> {
  T value;
  NumberBox(this.value);

  T getValue() => value;
}

void printIterable<T extends Iterable<dynamic>>(T iterable) {
  for (var item in iterable) {
    print(item);
  }
}

class AnimalCage<T extends Animal> {
  T animal;
  AnimalCage(this.animal);

  void sound() {
    animal.makeSound();
  }
}

class CacheProduct {
  String name;
  double price;

  CacheProduct(this.name, this.price);

  @override
  String toString() => 'Product(name: $name, price: $price)';
}

class Cache<T> {
  final Map<String, T> _storage = {};

  void set(String key, T value) {
    _storage[key] = value;
  }

  T? get(String key) => _storage[key];

  void remove(String key) {
    _storage.remove(key);
  }
}

class Repository<T> {
  final List<T> _items = [];

  void save(T item) => _items.add(item);

  T getById(int id) => _items[id];

  List<T> getAll() => _items;
}

T swap<T>(List<T> list, int i, int j) {
  T temp = list[i];
  list[i] = list[j];
  list[j] = temp;
  return temp;
}

class Triple<A, B, C> {
  A first;
  B second;
  C third;

  Triple(this.first, this.second, this.third);
}

class Stack<T> {
  final List<T> _items = [];

  void push(T item) => _items.add(item);

  T? pop() => _items.isEmpty ? null : _items.removeLast();

  T? peek() => _items.isEmpty ? null : _items.last;
}

List<T> mergeLists<T>(List<T> a, List<T> b) {
  return [...a, ...b];
}

class Response<T> {
  T? data;
  String? error;

  Response({this.data, this.error});
}

class GenericRepository<T> {
  final Map<int, T> _storage = {};

  void save(int id, T item) => _storage[id] = item;

  T? getById(int id) => _storage[id];

  List<T> getAll() => _storage.values.toList();

  void update(int id, T newItem) {
    if (_storage.containsKey(id)) {
      _storage[id] = newItem;
    }
  }

  void delete(int id) => _storage.remove(id);
}

class User {
  String name;
  int age;

  User(this.name, this.age);

  @override
  String toString() => 'User(name: $name, age: $age)';
}

class RepoProduct {
  String name;
  double price;

  RepoProduct(this.name, this.price);

  @override
  String toString() => 'Product(name: $name, price: $price)';
}

void main() {
  print("=== Masalah Tanpa Generic ===");
  try {
    var box = DynamicBox("Hello");
    int value = box.data;
    print(value);
  } catch (e) {
    print("Runtime Error: $e");
  }

  print("\n=== Solusi Generic ===");
  var stringBox = GenericBox<String>("Hello");
  print(stringBox.data);

  print("\n=== Generic Class ===");
  var myIntClass = MyClass<int>(10);
  print(myIntClass.getData());

  print("\n=== Generic Function ===");
  print(genericFunction<String>("hello"));

  print("\n=== Multiple Type Parameters ===");
  Pair<String, int>('age', 30).printPair();

  print("\n=== Combine Different Types ===");
  print(combine<String, int>("Number is", 10));

  print("\n=== Generic Extends ===");
  print(NumberBox<int>(10).getValue());

  print("\n=== Type Inference ===");
  print(inferenceFunction(10).runtimeType);

  print("\n=== Interface/Class Constraint ===");
  printIterable<List<int>>([1, 2, 3]);

  print("\n=== Abstract Class Constraint ===");
  AnimalCage<Dog>(Dog()).sound();

  print("\n=== Generic vs Dynamic vs Object ===");
  GenericBox<int> box1 = GenericBox<int>(42);
  print(box1.data);

  print("\n=== Cache Generic ===");
  var cache = Cache<CacheProduct>();
  cache.set('p1', CacheProduct('Laptop', 1000));
  print(cache.get('p1'));

  print("\n=== Praktik ===");
  var repo = Repository<String>();
  repo.save("Apple");
  print(repo.getAll());

  print("\n=== Latihan ===");
  var stack = Stack<int>();
  stack.push(10);
  stack.push(20);
  print(stack.pop());

  print("\n=== Challenge ===");
  var userRepo = GenericRepository<User>();
  userRepo.save(1, User('Alice', 25));
  print(userRepo.getAll());
}
