import 'package:orders/models/order.dart';

List<Order> dummyOrders = [
  Order(
    isActive: true,
    isPaid: false,
    itemsNumber: 1,
    location: "WF3V+6M6,Beirut,Lebanon",
  ),
  Order(
    isActive: false,
    isPaid: false,
    itemsNumber: 2,
    location: "WF3V+6M6,Beirut,Lebanon",
  ),
  Order(
    isActive: false,
    isPaid: true,
    itemsNumber: 3,
    location: "WF3V+6M6,Beirut,Lebanon",
  ),
];
