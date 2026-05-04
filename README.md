# Resume Materi Sesi 6
## Generic Dasar dalam Pemrograman Berorientasi Objek

**Nama :** Azhar Rizki Ismail 
**NIM :** 23141005P
**Kelas :** SI6KR
**Mata Kuliah :** Pemrograman Berorientasi Objek  

---

# Pendahuluan


Generic merupakan salah satu fitur penting dalam bahasa pemrograman Dart yang memungkinkan penulisan kode yang fleksibel dan dapat digunakan untuk berbagai tipe data. Dengan menggunakan generic, programmer dapat membuat struktur data maupun fungsi yang tidak bergantung pada satu tipe data tertentu, sehingga meningkatkan efisiensi dan keteraturan dalam pengembangan program.

Tanpa penggunaan generic, seringkali programmer harus menggunakan tipe data seperti dynamic atau Object yang berpotensi menimbulkan kesalahan pada saat runtime. Hal ini dapat menyebabkan kode menjadi kurang aman dan sulit dipelihara. Oleh karena itu, generic hadir sebagai solusi untuk memberikan keamanan tipe (type safety) sekaligus tetap mempertahankan fleksibilitas.

Dalam materi ini akan dibahas konsep dasar generic, mulai dari pengertian, sintaks, penggunaan pada class dan fungsi, hingga pembatasan tipe (type constraint). Selain itu, akan disertakan berbagai contoh implementasi, latihan, serta studi kasus untuk memperkuat pemahaman terhadap penggunaan generic dalam pemrograman Dart.


---

# Generic

## Pengertian Generic

Generic adalah fitur dalam pemrograman Dart yang memungkinkan class, function, atau collection bekerja dengan berbagai tipe data tanpa harus menuliskan kode terpisah untuk setiap tipe. Dengan generic, programmer dapat menentukan tipe data secara fleksibel menggunakan parameter tipe seperti <T>, sehingga kode menjadi lebih reusable, aman, dan terstruktur. Konsep ini membantu memastikan bahwa tipe data yang digunakan sesuai sejak compile-time, sehingga dapat mengurangi risiko kesalahan saat program dijalankan.

Manfaat Generic :
- Meningkatkan type safety (keamanan tipe)
- Mendukung code reusability (penggunaan ulang kode)
- Mempermudah compile-time checking
- Membuat kode lebih fleksibel dan terstruktur

## Masalah Tanpa Generic

Sebelum menggunakan generic, programmer sering memanfaatkan tipe data seperti dynamic untuk membuat kode yang fleksibel. Namun, pendekatan ini memiliki kelemahan karena semua tipe data dapat dimasukkan tanpa pembatasan, sehingga berisiko menimbulkan kesalahan saat runtime. Akibatnya, kode menjadi kurang aman, sulit dipelihara, dan tidak memiliki jaminan bahwa data yang digunakan sesuai dengan kebutuhan program.

### Contoh :

```dart
class Box {
  dynamic data;

  Box(this.data);
}

void main() {
  var box = Box("Hello"); // String

  int value = box.data; // Runtime error
  print(value);
}
```
<img width="1837" height="943" alt="Masalah tanpa generic" src="https://github.com/user-attachments/assets/1894d156-3f40-4f34-bca0-f756263dd193" />


## Solusi Dengan Generic

Masalah utama pada penggunaan dynamic adalah tidak adanya pembatasan tipe data, sehingga program rentan mengalami runtime error ketika tipe data yang digunakan tidak sesuai. Generic hadir sebagai solusi dengan memungkinkan programmer menentukan tipe data secara spesifik melalui parameter tipe seperti <T>, sehingga kesalahan dapat dicegah sejak compile-time. Dengan pendekatan ini, kode menjadi lebih aman, terstruktur, dan mampu digunakan kembali untuk berbagai tipe data tanpa mengorbankan keamanan tipe.

### Contoh :

```dart
class Box<T> {
  T data;

  Box(this.data);
}

void main() {
  var stringBox = Box<String>("Hello");

  String value = stringBox.data;
  print(value);

  // Compile-time error jika tipe tidak sesuai:
  // int wrongValue = stringBox.data;
}
```
<img width="1887" height="942" alt="Solusi dengan generic" src="https://github.com/user-attachments/assets/36e593f8-f18b-4aa5-94fc-8ef71cd263d1" />


## Sintaks Generic Dasar

Sintaks generic dalam Dart menggunakan parameter tipe seperti <T>, <E>, <K, V>, atau <R> untuk membuat class maupun function yang dapat bekerja dengan berbagai tipe data secara fleksibel. Parameter ini bertindak sebagai placeholder tipe yang akan ditentukan saat object dibuat atau function dipanggil. Dengan sintaks ini, programmer dapat menulis kode yang reusable tanpa kehilangan type safety, sehingga lebih efisien dan mudah dipelihara.

### Contoh Generic pada Class :

```dart
class MyClass<T> {
  T data;

  MyClass(this.data);

  T getData() {
    return data;
  }
}

void main() {
  var myIntClass = MyClass<int>(10);
  var myStringClass = MyClass<String>('test');

  print(myIntClass.getData());
  print(myStringClass.getData());
}
```
<img width="1885" height="940" alt="Generic pada Class" src="https://github.com/user-attachments/assets/71dc768b-185f-436c-8fec-81431c876b3b" />

### Contoh Generic pada Function :

```dart
T myFunc<T>(T value) {
  return value;
}

void main() {
  var intValue = myFunc<int>(100);
  var stringValue = myFunc<String>('hello');

  print(intValue);
  print(stringValue);
}
```
<img width="1886" height="943" alt="Generic pada Function" src="https://github.com/user-attachments/assets/afd71859-37b0-46bc-95ca-92fb13a5dc59" />


## Contoh Kasus Kelas Box<T>

```dart
class Box<T> {
  T? _value;

  Box(this._value);

  T? get value => _value;

  void setValue(T value) {
    _value = value;
  }
}

void main() {
  // Box dengan tipe int
  var intBox = Box<int>(10);
  print('Int Box Value: ${intBox.value}');
  intBox.setValue(20);
  print('Int Box Value After Set: ${intBox.value}');

  // Box dengan tipe String
  var stringBox = Box<String>('Hello, Generic!');
  print('String Box Value: ${stringBox.value}');
  stringBox.setValue('Hello World');
  print('String Box Value After Set: ${stringBox.value}');

  // Box dengan tipe double
  var doubleBox = Box<double>(3.14);
  print('Double Box Value: ${doubleBox.value}');
}
```
<img width="1885" height="942" alt="Contoh Kasus Kelas Box T" src="https://github.com/user-attachments/assets/cb3cb29b-87ae-454d-9fa8-1113ff420101" />


---

## Multiple Type Parameters

Multiple Type Parameters adalah penggunaan lebih dari satu parameter tipe dalam generic, seperti `<K, V>` atau `<A, B, C>`, yang memungkinkan satu class atau function menangani beberapa tipe data berbeda sekaligus. Konsep ini sangat berguna ketika sebuah struktur data membutuhkan pasangan atau kombinasi nilai dengan tipe yang berbeda, misalnya key-value atau data majemuk lainnya. Dengan multiple type parameters, kode menjadi lebih fleksibel, reusable, dan tetap type-safe.

### Contoh :

```dart
class Pair<K, V> {
  K key;
  V value;

  Pair(this.key, this.value);

  void printPair() {
    print('Key: $key, Value: $value');
  }
}

void main() {
  // Pair dengan String dan int
  var pair1 = Pair<String, int>('age', 30);
  pair1.printPair();

  // Pair dengan String dan String
  var pair2 = Pair<String, String>('name', 'Alice');
  pair2.printPair();

  // Pair dengan int dan double
  var pair3 = Pair<int, double>(1, 2.71);
  pair3.printPair();
}
```
<img width="1886" height="941" alt="Multiple Type Parameter" src="https://github.com/user-attachments/assets/2172a9d8-9ccd-4628-87da-c359d9209bcb" />


## Menggabungkan Dua Nilai Dengan Tipe Data Yang Berbeda

Generic juga dapat digunakan pada function dengan lebih dari satu parameter tipe untuk mengolah atau menggabungkan dua nilai yang memiliki tipe data berbeda. Dengan menggunakan beberapa type parameter seperti `<T, U>`, function dapat menerima berbagai kombinasi tipe tanpa perlu membuat function terpisah untuk setiap jenis data. Pendekatan ini membuat kode lebih fleksibel, reusable, dan tetap aman karena tipe data tetap terdefinisi dengan jelas.

### Contoh :

```dart
String combine<T, U>(T value1, U value2) {
  return '$value1, $value2';
}

void main() {
  var result1 = combine<String, int>('Number is', 10);
  print(result1);

  var result2 = combine<int, double>(10, 20.5);
  print(result2);
}
```
<img width="1886" height="943" alt="Menggabungkan Dua Nilai Dengan Tipe Data Yang Berbeda" src="https://github.com/user-attachments/assets/fdc07b43-6bcb-4db2-af50-dc1edc452d6a" />


## Generic dengan Extends

Generic dengan extends digunakan untuk membatasi tipe data yang dapat digunakan pada parameter generic agar hanya menerima tipe tertentu atau turunannya. Dengan pembatasan ini, programmer dapat memastikan bahwa generic hanya bekerja pada tipe data yang sesuai dengan kebutuhan logika program, sehingga meningkatkan keamanan dan mengurangi potensi kesalahan. Konsep ini sangat berguna ketika suatu class atau function membutuhkan kemampuan atau karakteristik khusus dari tipe data tertentu.

### Contoh :

```dart
class NumberBox<T extends num> {
  T value;

  NumberBox(this.value);

  T getValue() {
    return value;
  }
}

void main() {
  // Valid
  var intBox = NumberBox<int>(10);
  print('Int Box Value: ${intBox.getValue()}');

  var doubleBox = NumberBox<double>(3.14);
  print('Double Box Value: ${doubleBox.getValue()}');

  // Invalid
  // var stringBox = NumberBox<String>('Hello'); 
  // Error karena String bukan turunan dari num
}
```
<img width="1887" height="942" alt="Generic dengan Extends" src="https://github.com/user-attachments/assets/fcd30a9f-f918-4015-9488-e711f2b4289e" />


## Type Inference

Type Inference adalah kemampuan Dart untuk secara otomatis menentukan tipe data generic berdasarkan nilai atau konteks yang diberikan tanpa harus menuliskan tipe secara eksplisit. Fitur ini mempermudah penulisan kode karena programmer dapat membuat kode lebih ringkas tanpa kehilangan type safety. Dengan type inference, penggunaan generic menjadi lebih praktis sekaligus tetap aman dan mudah dibaca.

### Contoh :

```dart
T myFunc<T>(T value) {
  return value;
}

void main() {
  var intValue = myFunc(10); 
  print(intValue.runtimeType); // int

  var stringValue = myFunc("test"); 
  print(stringValue.runtimeType); // String
}
```
<img width="1886" height="941" alt="Type Inference" src="https://github.com/user-attachments/assets/6dd241a2-654f-40a0-9ba7-1c33fc06bf89" />


## Pembatasan Tipe dan Manfaatnya

Pembatasan tipe pada generic adalah mekanisme yang digunakan untuk menentukan jenis tipe data tertentu yang diperbolehkan dalam sebuah class atau function generic. Dengan adanya pembatasan ini, generic tidak lagi menerima semua tipe secara bebas, melainkan hanya tipe yang sesuai dengan aturan yang telah ditetapkan, seperti menggunakan extends. Tujuan utama dari pembatasan tipe adalah untuk meningkatkan keamanan, keterbacaan, dan kejelasan logika program.

Manfaat Pembatasan Tipe :
- Meningkatkan keamanan tipe (type safety) dan mengurangi risiko runtime error
- Membuat kode lebih jelas serta mudah dipahami
- Memungkinkan penggunaan method atau properti khusus dari tipe tertentu
- Mencegah penggunaan tipe data yang tidak sesuai dengan logika program
- Membantu perancangan kode generic yang lebih terstruktur dan terdefinisi


## Pembatasan Tipe pada Interface dan Class

Pembatasan tipe pada interface dan class digunakan untuk memastikan bahwa parameter generic hanya menerima tipe data yang memenuhi struktur atau perilaku tertentu. Dengan menggunakan extends, programmer dapat membatasi generic agar hanya bekerja pada class, interface, atau tipe tertentu yang sesuai dengan kebutuhan program. Pendekatan ini membuat penggunaan generic menjadi lebih aman, terarah, dan memungkinkan akses terhadap method atau properti yang dimiliki tipe tersebut.

### Contoh :

```dart
void printIterable<T extends Iterable<dynamic>>(T iterable) {
  for (var item in iterable) {
    print(item);
  }
}

void main() {
  printIterable<List<int>>([1, 2, 3]);

  printIterable<Set<String>>({'apple', 'banana'});

  // Invalid
  // printIterable<int>(10);
  // Error karena int bukan turunan dari Iterable
}
```
<img width="1887" height="941" alt="Pembatasan Tipe pada Interface dan Class" src="https://github.com/user-attachments/assets/989dfd7d-a9aa-4cae-8569-0e64bb28d6ee" />


## Pembatasan Tipe dengan Class Abstract

Pembatasan tipe dengan abstract class digunakan untuk memastikan bahwa generic hanya menerima objek yang berasal dari abstract class tertentu atau turunannya. Dengan cara ini, programmer dapat menjamin bahwa setiap tipe yang digunakan memiliki method atau struktur yang telah ditentukan oleh abstract class tersebut. Pendekatan ini sangat berguna untuk menjaga konsistensi perilaku objek sekaligus meningkatkan keamanan dan keteraturan kode.

### Contoh :

```dart
abstract class Animal {
  void makeSound();
}

class Dog implements Animal {
  @override
  void makeSound() {
    print('Woof!');
  }
}

class Cat implements Animal {
  @override
  void makeSound() {
    print('Meow!');
  }
}

class AnimalCage<T extends Animal> {
  T animal;

  AnimalCage(this.animal);

  void sound() {
    animal.makeSound();
  }
}

void main() {
  var dogCage = AnimalCage<Dog>(Dog());
  dogCage.sound();

  var catCage = AnimalCage<Cat>(Cat());
  catCage.sound();

  // Invalid
  // var stringCage = AnimalCage<String>("test");
}
```
<img width="1887" height="941" alt="Pembatasan Tipe dengan Class Abstract" src="https://github.com/user-attachments/assets/ee3077b8-5e96-4b3e-ae21-b44fa366ed69" />


## Generic vs Dynamic vs Object

Generic, dynamic, dan Object merupakan tiga pendekatan berbeda dalam menangani tipe data di Dart. Generic memberikan type safety sejak compile-time karena tipe data ditentukan secara spesifik, sehingga lebih aman dan efisien. dynamic menawarkan fleksibilitas penuh tanpa pengecekan tipe saat compile-time, tetapi berisiko menimbulkan runtime error, sedangkan Object lebih aman dibanding dynamic karena tetap merupakan tipe dasar, namun sering membutuhkan casting saat digunakan.

### Contoh :

```dart
class Box<T> {
  T data;

  Box(this.data);
}

void main() {
  // Generic
  Box<int> box1 = Box<int>(42);
  print('Generic: ${box1.data}');

  // Dynamic
  dynamic box2 = 42;
  print('Dynamic: $box2');

  // Object
  Object box3 = 42;
  int value = box3 as int;
  print('Object: $value');
}
```
<img width="1887" height="943" alt="Generic vs Dynamic vs Object" src="https://github.com/user-attachments/assets/9fdd260b-0306-4b0b-8d26-ccf37cb7eb18" />


## Contoh Kasus Cache Generic

```dart
class Product {
  String name;
  double price;

  Product(this.name, this.price);

  @override
  String toString() {
    return 'Product(name: $name, price: $price)';
  }
}

class Cache<T> {
  final Map<String, T> _storage = {};

  void set(String key, T value) {
    _storage[key] = value;
  }

  T? get(String key) {
    return _storage[key];
  }

  void remove(String key) {
    _storage.remove(key);
  }
}

void main() {
  // Cache untuk String
  var userCache = Cache<String>();
  userCache.set('name', 'Alice');
  print(userCache.get('name'));

  // Cache untuk Product
  var productCache = Cache<Product>();
  productCache.set('p1', Product('Laptop', 1000));
  print(productCache.get('p1'));

  // Remove data
  productCache.remove('p1');
  print(productCache.get('p1'));
}
```
<img width="1886" height="943" alt="Contoh Kasus Cache Generic" src="https://github.com/user-attachments/assets/31015e00-16f7-42d3-bcc1-9f07db9e4a87" />


---

# Kesimpulan

Generic merupakan fitur penting dalam Dart yang memungkinkan programmer membuat kode yang fleksibel, reusable, dan tetap aman untuk berbagai tipe data. Dengan generic, class maupun function dapat digunakan kembali tanpa perlu menulis kode terpisah untuk setiap tipe, sehingga pengembangan program menjadi lebih efisien. Selain itu, generic juga meningkatkan type safety karena kesalahan tipe dapat dideteksi sejak compile-time.

Penggunaan generic menjadi semakin optimal melalui fitur seperti multiple type parameters, type inference, serta pembatasan tipe menggunakan extends, interface, maupun abstract class. Fitur-fitur tersebut memberikan kontrol yang lebih baik terhadap tipe data yang digunakan sehingga kode lebih terstruktur, jelas, dan sesuai dengan kebutuhan logika program. Dengan demikian, generic tidak hanya memberikan fleksibilitas, tetapi juga membantu menjaga kualitas desain perangkat lunak.

Secara keseluruhan, pemahaman terhadap generic sangat penting dalam pemrograman modern karena mampu meningkatkan keamanan, performa, dan keterbacaan kode. Generic menjadi solusi yang lebih baik dibandingkan penggunaan dynamic atau Object dalam banyak kasus karena mampu menyeimbangkan fleksibilitas dengan keamanan tipe. Dengan menguasai generic, programmer dapat membangun sistem yang lebih scalable, maintainable, dan profesional.

---

# Praktik

## Generic Class & Fungsi

```dart
class Repository<T> {
  final List<T> _items = [];

  void save(T item) {
    _items.add(item);
  }

  T getById(int id) {
    return _items[id];
  }

  List<T> getAll() {
    return _items;
  }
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

void main() {
  // Repository
  var repo = Repository<String>();
  repo.save("Apple");
  repo.save("Banana");

  print(repo.getById(0));
  print(repo.getAll());

  // Swap
  var numbers = [1, 2, 3];
  swap(numbers, 0, 2);
  print(numbers);

  // Triple
  var triple = Triple<String, int, double>("Age", 25, 175.5);
  print('${triple.first}, ${triple.second}, ${triple.third}');
}
```
<img width="1887" height="942" alt="Praktik 1" src="https://github.com/user-attachments/assets/662ffc89-cd0e-45c2-97ba-0891d4d52c94" />


---

# Latihan

```dart
class Stack<T> {
  final List<T> _items = [];

  void push(T item) {
    _items.add(item);
  }

  T? pop() {
    if (_items.isEmpty) return null;
    return _items.removeLast();
  }

  T? peek() {
    if (_items.isEmpty) return null;
    return _items.last;
  }
}

List<T> mergeLists<T>(List<T> a, List<T> b) {
  return [...a, ...b];
}

class Response<T> {
  T? data;
  String? error;

  Response({this.data, this.error});
}

void main() {
  // Stack
  var stack = Stack<int>();
  stack.push(10);
  stack.push(20);
  stack.push(30);

  print('Peek: ${stack.peek()}');
  print('Pop: ${stack.pop()}');
  print('Peek After Pop: ${stack.peek()}');

  // mergeLists
  var list1 = [1, 2, 3];
  var list2 = [4, 5, 6];
  var merged = mergeLists(list1, list2);

  print('Merged List: $merged');

  // Response
  var successResponse = Response<String>(data: 'Data berhasil diambil');
  var errorResponse = Response<String>(error: 'Terjadi kesalahan');

  print('Success Response: ${successResponse.data}');
  print('Error Response: ${errorResponse.error}');
}
```
<img width="1885" height="942" alt="Latihan" src="https://github.com/user-attachments/assets/3e99ba92-b352-4c6d-8a9b-3a068fbeb07f" />


---

# Challenge

```dart
class GenericRepository<T> {
  final Map<int, T> _storage = {};

  void save(int id, T item) {
    _storage[id] = item;
  }

  T? getById(int id) {
    return _storage[id];
  }

  List<T> getAll() {
    return _storage.values.toList();
  }

  void update(int id, T newItem) {
    if (_storage.containsKey(id)) {
      _storage[id] = newItem;
    }
  }

  void delete(int id) {
    _storage.remove(id);
  }
}

class User {
  String name;
  int age;

  User(this.name, this.age);

  @override
  String toString() {
    return 'User(name: $name, age: $age)';
  }
}

class Product {
  String name;
  double price;

  Product(this.name, this.price);

  @override
  String toString() {
    return 'Product(name: $name, price: $price)';
  }
}

void main() {
  // Repository User
  var userRepo = GenericRepository<User>();
  userRepo.save(1, User('Alice', 25));
  userRepo.save(2, User('Bob', 30));

  print('All Users: ${userRepo.getAll()}');
  print('User ID 1: ${userRepo.getById(1)}');

  userRepo.update(1, User('Alice Updated', 26));
  print('Updated User ID 1: ${userRepo.getById(1)}');

  userRepo.delete(2);
  print('Users After Delete: ${userRepo.getAll()}');

  // Repository Product
  var productRepo = GenericRepository<Product>();
  productRepo.save(1, Product('Laptop', 15000));
  productRepo.save(2, Product('Mouse', 250));

  print('All Products: ${productRepo.getAll()}');
}
```
<img width="1887" height="942" alt="Challange" src="https://github.com/user-attachments/assets/d6dda901-6182-415f-bda4-228b6b2e73be" />
