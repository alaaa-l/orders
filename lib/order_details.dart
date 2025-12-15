import 'package:flutter/material.dart';
import 'package:orders/models/order.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    int shortId = order.id.hashCode.abs() % 1000000;

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 250, 249, 249).withOpacity(0.4),
            offset: Offset(5, 5),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: screenHeight * 0.09,
            width: screenWidth * 0.9,
            decoration: BoxDecoration(
              color: const Color.fromARGB(159, 239, 236, 236),
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14.0,
                    horizontal: 12.0,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Order:',
                            style: TextStyle(color: Colors.grey, fontSize: 17),
                          ),
                          Spacer(),
                          Container(
                            width: screenWidth * 0.18,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 251, 201, 197),
                              borderRadius: BorderRadius.circular(23),
                            ),
                            child: Center(
                              child: Text(
                                textAlign: TextAlign.center,
                                order.isPaid ? 'Paid' : 'Unpaid',
                                style: TextStyle(
                                  color: order.isPaid
                                      ? Colors.green
                                      : Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            '# $shortId',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: screenWidth * 0.02),
                          Text(
                            '(${order.itemsNumber} ${order.itemsNumber == 1 ? 'item' : 'items'})',
                            style: const TextStyle(color: Colors.grey),
                          ),

                          Spacer(),
                          Text(
                            'COD',
                            style: TextStyle(color: Colors.grey, fontSize: 15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: screenHeight * 0.14,
            width: screenWidth * 0.9,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.store, size: 50),
                    Text(
                      'Store Location',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.grey, size: 35),
                    SizedBox(width: screenWidth * 0.02),
                    Text(
                      order.location,
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    Spacer(),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Details',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.orange,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
