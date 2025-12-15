import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Order {
  Order({
    required this.isActive,
    required this.isPaid,
    required this.itemsNumber,
    required this.location,
  }) : id = uuid.v4();
  bool isActive;
  String id;
  bool isPaid;
  int itemsNumber;
  String location;
}
