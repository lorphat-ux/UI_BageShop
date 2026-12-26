import 'package:flutter/material.dart';

class BagItem {
  final String name;
  final String price;
  final String discount;
  final Color color;
  final String imageUrl;

  const BagItem(
    this.name,
    this.price,
    this.discount,
    this.color, {
    this.imageUrl = '',
  });
}

final kSampleItems = [
  BagItem(
    'GUCCI',
    r'$28.99',
    '29%',
    Colors.brown,
    imageUrl:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&q=80',
  ),
  BagItem(
    'Pedro Bag',
    r'$51.99',
    '15%',
    Colors.blueGrey,
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&q=80',
  ),
  BagItem(
    'Nike Bag',
    r'$38.99',
    '10%',
    Colors.teal,
    imageUrl:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
  ),
  BagItem(
    'Lacoste Bag',
    r'$45.99',
    '20%',
    Colors.indigo,
    imageUrl:
        'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=600&q=80',
  ),
];
