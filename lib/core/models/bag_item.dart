import 'package:flutter/material.dart';

class BagItem {
  final String name;
  final String price;
  final String discount;
  final Color color;

  const BagItem(this.name, this.price, this.discount, this.color);
}

final kSampleItems = [
  BagItem('GUCCI', r'$28.99', '29%', Colors.brown),
  BagItem('Item name', r'$51.99', '15%', Colors.blueGrey),
  BagItem('Item name', r'$38.99', '10%', Colors.teal),
  BagItem('Item name', r'$45.99', '20%', Colors.indigo),
];
