import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/widgets/search_bar_button.dart';
import '../product/product_detail_screen.dart';

// ── Data model ───────────────────────────────

class _BagProduct {
  final String id;
  final String name;
  final String brand;
  final int price;
  final Color bg;
  final Color accent;
  final String imageSource;

  const _BagProduct({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.bg,
    required this.accent,
    required this.imageSource,
  });
}

// ── 100 bag products ─────────────────────────

const List<_BagProduct> _bags = [
  // Pedro (20)
  _BagProduct(id:'p1',  name:'Pedro Structured Tote',   brand:'Pedro',   price:89,   bg:Color(0xFFE8EEF5), accent:Color(0xFF2B4C7E), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400'),
  _BagProduct(id:'p2',  name:'Pedro Mini Satchel',       brand:'Pedro',   price:74,   bg:Color(0xFFECEAF6), accent:Color(0xFF534B9E), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400'),
  _BagProduct(id:'p3',  name:'Pedro Chain Bag',          brand:'Pedro',   price:112,  bg:Color(0xFFF5EEE8), accent:Color(0xFF7E4C2B), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400'),
  _BagProduct(id:'p4',  name:'Pedro Top Handle',         brand:'Pedro',   price:95,   bg:Color(0xFFEEF5E8), accent:Color(0xFF4C7E2B), imageSource:'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400'),
  _BagProduct(id:'p5',  name:'Pedro Flap Bag',           brand:'Pedro',   price:68,   bg:Color(0xFFE8F5F0), accent:Color(0xFF2B7E6A), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400'),
  _BagProduct(id:'p6',  name:'Pedro Bucket Bag',         brand:'Pedro',   price:83,   bg:Color(0xFFF5E8EE), accent:Color(0xFF7E2B4C), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400'),
  _BagProduct(id:'p7',  name:'Pedro Clutch Wallet',      brand:'Pedro',   price:49,   bg:Color(0xFFEEE8F5), accent:Color(0xFF4C2B7E), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400'),
  _BagProduct(id:'p8',  name:'Pedro Crossbody Zip',      brand:'Pedro',   price:77,   bg:Color(0xFFE8F5F5), accent:Color(0xFF2B7E7E), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400'),
  _BagProduct(id:'p9',  name:'Pedro Shopper Tote',       brand:'Pedro',   price:91,   bg:Color(0xFFF5F5E8), accent:Color(0xFF7E7E2B), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400'),
  _BagProduct(id:'p10', name:'Pedro Leather Pouch',      brand:'Pedro',   price:42,   bg:Color(0xFFF0EAF5), accent:Color(0xFF6A2B7E), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400'),
  _BagProduct(id:'p11', name:'Pedro Evening Bag',        brand:'Pedro',   price:130,  bg:Color(0xFFE8EEF5), accent:Color(0xFF2B4C7E), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400'),
  _BagProduct(id:'p12', name:'Pedro Zip Around',         brand:'Pedro',   price:66,   bg:Color(0xFFECEAF6), accent:Color(0xFF534B9E), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=12'),
  _BagProduct(id:'p13', name:'Pedro Mini Crossbody',     brand:'Pedro',   price:58,   bg:Color(0xFFF5EEE8), accent:Color(0xFF7E4C2B), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=13'),
  _BagProduct(id:'p14', name:'Pedro Belt Bag',           brand:'Pedro',   price:71,   bg:Color(0xFFEEF5E8), accent:Color(0xFF4C7E2B), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=14'),
  _BagProduct(id:'p15', name:'Pedro Wristlet',           brand:'Pedro',   price:35,   bg:Color(0xFFE8F5F0), accent:Color(0xFF2B7E6A), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=15'),
  _BagProduct(id:'p16', name:'Pedro Saddle Bag',         brand:'Pedro',   price:102,  bg:Color(0xFFF5E8EE), accent:Color(0xFF7E2B4C), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=16'),
  _BagProduct(id:'p17', name:'Pedro Camera Bag',         brand:'Pedro',   price:88,   bg:Color(0xFFEEE8F5), accent:Color(0xFF4C2B7E), imageSource:'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400&sig=17'),
  _BagProduct(id:'p18', name:'Pedro Quilted Bag',        brand:'Pedro',   price:115,  bg:Color(0xFFE8F5F5), accent:Color(0xFF2B7E7E), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=18'),
  _BagProduct(id:'p19', name:'Pedro Shoulder Zip',       brand:'Pedro',   price:79,   bg:Color(0xFFF5F5E8), accent:Color(0xFF7E7E2B), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=19'),
  _BagProduct(id:'p20', name:'Pedro Hobo Bag',           brand:'Pedro',   price:93,   bg:Color(0xFFF0EAF5), accent:Color(0xFF6A2B7E), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=20'),
  // Nike (20)
  _BagProduct(id:'n1',  name:'Nike Heritage Crossbody',  brand:'Nike',    price:45,   bg:Color(0xFFF3E8E8), accent:Color(0xFFB8332A), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=n1'),
  _BagProduct(id:'n2',  name:'Nike Club Duffel',         brand:'Nike',    price:62,   bg:Color(0xFFE6F2F5), accent:Color(0xFF1E6F88), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=n2'),
  _BagProduct(id:'n3',  name:'Nike Gym Sack',            brand:'Nike',    price:28,   bg:Color(0xFFE8F3E8), accent:Color(0xFF2AB832), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=n3'),
  _BagProduct(id:'n4',  name:'Nike Brasilia Backpack',   brand:'Nike',    price:55,   bg:Color(0xFFF3EEE8), accent:Color(0xFFB87A32), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=n4'),
  _BagProduct(id:'n5',  name:'Nike Sportswear Bag',      brand:'Nike',    price:40,   bg:Color(0xFFEEE8F3), accent:Color(0xFF7A32B8), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=n5'),
  _BagProduct(id:'n6',  name:'Nike Air Max Bag',         brand:'Nike',    price:72,   bg:Color(0xFFE8F3F0), accent:Color(0xFF32B897), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=n6'),
  _BagProduct(id:'n7',  name:'Nike Utility Speed',       brand:'Nike',    price:65,   bg:Color(0xFFF0E8F3), accent:Color(0xFF9732B8), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=n7'),
  _BagProduct(id:'n8',  name:'Nike Hoops Elite',         brand:'Nike',    price:80,   bg:Color(0xFFF3E8F0), accent:Color(0xFFB83278), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=n8'),
  _BagProduct(id:'n9',  name:'Nike Vapor Duffel',        brand:'Nike',    price:95,   bg:Color(0xFFE8EEF3), accent:Color(0xFF324CB8), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=n9'),
  _BagProduct(id:'n10', name:'Nike Alpha Adapt',         brand:'Nike',    price:110,  bg:Color(0xFFF3F0E8), accent:Color(0xFFB8A032), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=n10'),
  _BagProduct(id:'n11', name:'Nike Essentials Bag',      brand:'Nike',    price:35,   bg:Color(0xFFF3E8E8), accent:Color(0xFFB8332A), imageSource:'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400&sig=n11'),
  _BagProduct(id:'n12', name:'Nike Sport Duffel',        brand:'Nike',    price:58,   bg:Color(0xFFE6F2F5), accent:Color(0xFF1E6F88), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=n12'),
  _BagProduct(id:'n13', name:'Nike Drawstring Bag',      brand:'Nike',    price:22,   bg:Color(0xFFE8F3E8), accent:Color(0xFF2AB832), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=n13'),
  _BagProduct(id:'n14', name:'Nike Slim Pouch',          brand:'Nike',    price:30,   bg:Color(0xFFF3EEE8), accent:Color(0xFFB87A32), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=n14'),
  _BagProduct(id:'n15', name:'Nike Run Vest',            brand:'Nike',    price:48,   bg:Color(0xFFEEE8F3), accent:Color(0xFF7A32B8), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=n15'),
  _BagProduct(id:'n16', name:'Nike Utility Bag',         brand:'Nike',    price:67,   bg:Color(0xFFE8F3F0), accent:Color(0xFF32B897), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=n16'),
  _BagProduct(id:'n17', name:'Nike Pro Bag',             brand:'Nike',    price:75,   bg:Color(0xFFF0E8F3), accent:Color(0xFF9732B8), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=n17'),
  _BagProduct(id:'n18', name:'Nike Swim Bag',            brand:'Nike',    price:42,   bg:Color(0xFFF3E8F0), accent:Color(0xFFB83278), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=n18'),
  _BagProduct(id:'n19', name:'Nike Away Duffel',         brand:'Nike',    price:88,   bg:Color(0xFFE8EEF3), accent:Color(0xFF324CB8), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=n19'),
  _BagProduct(id:'n20', name:'Nike Max Air Bag',         brand:'Nike',    price:120,  bg:Color(0xFFF3F0E8), accent:Color(0xFFB8A032), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=n20'),
  // GUCCI (20)
  _BagProduct(id:'g1',  name:'Gucci Mini Shoulder',      brand:'GUCCI',   price:1250, bg:Color(0xFFE7F0EC), accent:Color(0xFF1F6E54), imageSource:'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400&sig=g1'),
  _BagProduct(id:'g2',  name:'Gucci Ophidia Bag',        brand:'GUCCI',   price:1480, bg:Color(0xFFF0E7EC), accent:Color(0xFF6E1F4A), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=g2'),
  _BagProduct(id:'g3',  name:'Gucci Marmont Flap',       brand:'GUCCI',   price:1890, bg:Color(0xFFECE7F0), accent:Color(0xFF4A1F6E), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=g3'),
  _BagProduct(id:'g4',  name:'Gucci Dionysus Bag',       brand:'GUCCI',   price:2100, bg:Color(0xFFE7ECF0), accent:Color(0xFF1F4A6E), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=g4'),
  _BagProduct(id:'g5',  name:'Gucci Soho Disco',         brand:'GUCCI',   price:980,  bg:Color(0xFFF0ECE7), accent:Color(0xFF6E4A1F), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=g5'),
  _BagProduct(id:'g6',  name:'Gucci Sylvie Top',         brand:'GUCCI',   price:1650, bg:Color(0xFFECF0E7), accent:Color(0xFF4A6E1F), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=g6'),
  _BagProduct(id:'g7',  name:'Gucci 1955 Horsebit',      brand:'GUCCI',   price:2340, bg:Color(0xFFE7F0F0), accent:Color(0xFF1F6E6E), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=g7'),
  _BagProduct(id:'g8',  name:'Gucci Jackie Bag',         brand:'GUCCI',   price:1780, bg:Color(0xFFF0E7E7), accent:Color(0xFF6E1F1F), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=g8'),
  _BagProduct(id:'g9',  name:'Gucci Blondie Bag',        brand:'GUCCI',   price:1120, bg:Color(0xFFE7EEF0), accent:Color(0xFF1F4E6E), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=g9'),
  _BagProduct(id:'g10', name:'Gucci Bamboo Bag',         brand:'GUCCI',   price:2560, bg:Color(0xFFF0EEE7), accent:Color(0xFF6E4E1F), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=g10'),
  _BagProduct(id:'g11', name:'Gucci GG Canvas',          brand:'GUCCI',   price:1340, bg:Color(0xFFE7F0EC), accent:Color(0xFF1F6E54), imageSource:'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400&sig=g11'),
  _BagProduct(id:'g12', name:'Gucci Leather Tote',       brand:'GUCCI',   price:1560, bg:Color(0xFFF0E7EC), accent:Color(0xFF6E1F4A), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=g12'),
  _BagProduct(id:'g13', name:'Gucci Chain Wallet',       brand:'GUCCI',   price:890,  bg:Color(0xFFECE7F0), accent:Color(0xFF4A1F6E), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=g13'),
  _BagProduct(id:'g14', name:'Gucci Belt Bag',           brand:'GUCCI',   price:760,  bg:Color(0xFFE7ECF0), accent:Color(0xFF1F4A6E), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=g14'),
  _BagProduct(id:'g15', name:'Gucci Zip Around',         brand:'GUCCI',   price:1090, bg:Color(0xFFF0ECE7), accent:Color(0xFF6E4A1F), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=g15'),
  _BagProduct(id:'g16', name:'Gucci Clutch Bag',         brand:'GUCCI',   price:1230, bg:Color(0xFFECF0E7), accent:Color(0xFF4A6E1F), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=g16'),
  _BagProduct(id:'g17', name:'Gucci Evening Bag',        brand:'GUCCI',   price:1870, bg:Color(0xFFE7F0F0), accent:Color(0xFF1F6E6E), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=g17'),
  _BagProduct(id:'g18', name:'Gucci Boston Bag',         brand:'GUCCI',   price:2200, bg:Color(0xFFF0E7E7), accent:Color(0xFF6E1F1F), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=g18'),
  _BagProduct(id:'g19', name:'Gucci Print Shopper',      brand:'GUCCI',   price:1450, bg:Color(0xFFE7EEF0), accent:Color(0xFF1F4E6E), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=g19'),
  _BagProduct(id:'g20', name:'Gucci Bucket Bag',         brand:'GUCCI',   price:1670, bg:Color(0xFFF0EEE7), accent:Color(0xFF6E4E1F), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=g20'),
  // Lacoste (20)
  _BagProduct(id:'l1',  name:'Lacoste Daily Backpack',   brand:'Lacoste', price:135,  bg:Color(0xFFF4EFE4), accent:Color(0xFF8C6239), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=l1'),
  _BagProduct(id:'l2',  name:'Lacoste Zip Tote',         brand:'Lacoste', price:98,   bg:Color(0xFFE4F4EF), accent:Color(0xFF398C62), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=l2'),
  _BagProduct(id:'l3',  name:'Lacoste Neocroc Bag',      brand:'Lacoste', price:145,  bg:Color(0xFFEFE4F4), accent:Color(0xFF62398C), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=l3'),
  _BagProduct(id:'l4',  name:'Lacoste Court Bag',        brand:'Lacoste', price:112,  bg:Color(0xFFE4EFF4), accent:Color(0xFF39628C), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=l4'),
  _BagProduct(id:'l5',  name:'Lacoste Mini Crossbody',   brand:'Lacoste', price:79,   bg:Color(0xFFF4E4EF), accent:Color(0xFF8C3962), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=l5'),
  _BagProduct(id:'l6',  name:'Lacoste Weekend Bag',      brand:'Lacoste', price:189,  bg:Color(0xFFEFF4E4), accent:Color(0xFF628C39), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=l6'),
  _BagProduct(id:'l7',  name:'Lacoste Croco Bag',        brand:'Lacoste', price:160,  bg:Color(0xFFF4EFE4), accent:Color(0xFF8C6239), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=l7'),
  _BagProduct(id:'l8',  name:'Lacoste Slim Wallet',      brand:'Lacoste', price:55,   bg:Color(0xFFE4F4EF), accent:Color(0xFF398C62), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=l8'),
  _BagProduct(id:'l9',  name:'Lacoste Sport Bag',        brand:'Lacoste', price:88,   bg:Color(0xFFEFE4F4), accent:Color(0xFF62398C), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=l9'),
  _BagProduct(id:'l10', name:'Lacoste Shoulder Bag',     brand:'Lacoste', price:125,  bg:Color(0xFFE4EFF4), accent:Color(0xFF39628C), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=l10'),
  _BagProduct(id:'l11', name:'Lacoste Duffel Bag',       brand:'Lacoste', price:175,  bg:Color(0xFFF4E4EF), accent:Color(0xFF8C3962), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=l11'),
  _BagProduct(id:'l12', name:'Lacoste Bucket Bag',       brand:'Lacoste', price:109,  bg:Color(0xFFEFF4E4), accent:Color(0xFF628C39), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=l12'),
  _BagProduct(id:'l13', name:'Lacoste Zip Crossbody',    brand:'Lacoste', price:92,   bg:Color(0xFFF4EFE4), accent:Color(0xFF8C6239), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=l13'),
  _BagProduct(id:'l14', name:'Lacoste Polo Bag',         brand:'Lacoste', price:138,  bg:Color(0xFFE4F4EF), accent:Color(0xFF398C62), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=l14'),
  _BagProduct(id:'l15', name:'Lacoste Tennis Tote',      brand:'Lacoste', price:148,  bg:Color(0xFFEFE4F4), accent:Color(0xFF62398C), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=l15'),
  _BagProduct(id:'l16', name:'Lacoste Belt Bag',         brand:'Lacoste', price:72,   bg:Color(0xFFE4EFF4), accent:Color(0xFF39628C), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=l16'),
  _BagProduct(id:'l17', name:'Lacoste Monogram Bag',     brand:'Lacoste', price:165,  bg:Color(0xFFF4E4EF), accent:Color(0xFF8C3962), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=l17'),
  _BagProduct(id:'l18', name:'Lacoste City Bag',         brand:'Lacoste', price:118,  bg:Color(0xFFEFF4E4), accent:Color(0xFF628C39), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=l18'),
  _BagProduct(id:'l19', name:'Lacoste Chantaco Bag',     brand:'Lacoste', price:195,  bg:Color(0xFFF4EFE4), accent:Color(0xFF8C6239), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=l19'),
  _BagProduct(id:'l20', name:'Lacoste Mini Pouch',       brand:'Lacoste', price:48,   bg:Color(0xFFE4F4EF), accent:Color(0xFF398C62), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=l20'),
  // Mix (20)
  _BagProduct(id:'m1',  name:'Pedro Chain Clutch',       brand:'Pedro',   price:60,   bg:Color(0xFFECEAF6), accent:Color(0xFF534B9E), imageSource:'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=400&sig=m1'),
  _BagProduct(id:'m2',  name:'Nike Tech Backpack',       brand:'Nike',    price:85,   bg:Color(0xFFE8F3E8), accent:Color(0xFF2AB832), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=m2'),
  _BagProduct(id:'m3',  name:'Gucci Ophidia Mini',       brand:'GUCCI',   price:1100, bg:Color(0xFFECE7F0), accent:Color(0xFF4A1F6E), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=m3'),
  _BagProduct(id:'m4',  name:'Lacoste Active Bag',       brand:'Lacoste', price:82,   bg:Color(0xFFEFE4F4), accent:Color(0xFF62398C), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=m4'),
  _BagProduct(id:'m5',  name:'Pedro Zip Shoulder',       brand:'Pedro',   price:84,   bg:Color(0xFFE8F5F0), accent:Color(0xFF2B7E6A), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=m5'),
  _BagProduct(id:'m6',  name:'Nike Cheyenne Bag',        brand:'Nike',    price:52,   bg:Color(0xFFF3EEE8), accent:Color(0xFFB87A32), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=m6'),
  _BagProduct(id:'m7',  name:'Gucci Leather Belt',       brand:'GUCCI',   price:950,  bg:Color(0xFFE7ECF0), accent:Color(0xFF1F4A6E), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=m7'),
  _BagProduct(id:'m8',  name:'Lacoste Zip Pouch',        brand:'Lacoste', price:65,   bg:Color(0xFFE4EFF4), accent:Color(0xFF39628C), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=m8'),
  _BagProduct(id:'m9',  name:'Pedro Leather Tote',       brand:'Pedro',   price:97,   bg:Color(0xFFF5E8EE), accent:Color(0xFF7E2B4C), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=m9'),
  _BagProduct(id:'m10', name:'Nike Radiate Bag',         brand:'Nike',    price:38,   bg:Color(0xFFEEE8F3), accent:Color(0xFF7A32B8), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=m10'),
  _BagProduct(id:'m11', name:'Gucci Velvet Bag',         brand:'GUCCI',   price:2050, bg:Color(0xFFF0ECE7), accent:Color(0xFF6E4A1F), imageSource:'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&sig=m11'),
  _BagProduct(id:'m12', name:'Lacoste Club Bag',         brand:'Lacoste', price:105,  bg:Color(0xFFF4E4EF), accent:Color(0xFF8C3962), imageSource:'https://images.unsplash.com/photo-1575032617751-6ddec2089882?w=400&sig=m12'),
  _BagProduct(id:'m13', name:'Pedro Mini Flap',          brand:'Pedro',   price:55,   bg:Color(0xFFEEE8F5), accent:Color(0xFF4C2B7E), imageSource:'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=400&sig=m13'),
  _BagProduct(id:'m14', name:'Nike Jordan Bag',          brand:'Nike',    price:70,   bg:Color(0xFFE8F3F0), accent:Color(0xFF32B897), imageSource:'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&sig=m14'),
  _BagProduct(id:'m15', name:'Gucci Raffia Bag',         brand:'GUCCI',   price:1380, bg:Color(0xFFECF0E7), accent:Color(0xFF4A6E1F), imageSource:'https://images.unsplash.com/photo-1565026057447-bc90a3dceb87?w=400&sig=m15'),
  _BagProduct(id:'m16', name:'Lacoste Quilted Bag',      brand:'Lacoste', price:142,  bg:Color(0xFFEFF4E4), accent:Color(0xFF628C39), imageSource:'https://images.unsplash.com/photo-1491553895911-0055eca6402d?w=400&sig=m16'),
  _BagProduct(id:'m17', name:'Pedro Monogram Bag',       brand:'Pedro',   price:108,  bg:Color(0xFFE8F5F5), accent:Color(0xFF2B7E7E), imageSource:'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&sig=m17'),
  _BagProduct(id:'m18', name:'Nike Elite Bag',           brand:'Nike',    price:92,   bg:Color(0xFFF0E8F3), accent:Color(0xFF9732B8), imageSource:'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&sig=m18'),
  _BagProduct(id:'m19', name:'Gucci Flora Bag',          brand:'GUCCI',   price:1720, bg:Color(0xFFE7F0F0), accent:Color(0xFF1F6E6E), imageSource:'https://images.unsplash.com/photo-1622560480654-d96214fdc887?w=400&sig=m19'),
  _BagProduct(id:'m20', name:'Lacoste Nylon Bag',        brand:'Lacoste', price:88,   bg:Color(0xFFF4EFE4), accent:Color(0xFF8C6239), imageSource:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&sig=m20'),
];

// ── Menu Screen ──────────────────────────────

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _brandIdx = 0;
  static const _brands = ['All', 'Pedro', 'Nike', 'GUCCI', 'Lacoste'];

  List<_BagProduct> get _filtered {
    final sel = _brands[_brandIdx];
    if (sel == 'All') return _bags;
    return _bags.where((b) => b.brand == sel).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: const [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Our product 😊',
                              style: TextStyle(color: Colors.grey, fontSize: 12)),
                          SizedBox(height: 4),
                          Text('Special for you!',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        ],
                      ),
                    ),
                    Icon(Icons.notifications_outlined),
                  ],
                ),
              ),
            ),
            // Search
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SearchBarButton(hint: 'Search your bags'),
              ),
            ),
            // Brand filter
            SliverToBoxAdapter(
              child: SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  itemCount: _brands.length,
                  itemBuilder: (_, i) {
                    final sel = _brandIdx == i;
                    return GestureDetector(
                      onTap: () => setState(() => _brandIdx = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(
                          color: sel ? kDark : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: sel ? kDark : Colors.grey.shade300),
                        ),
                        child: Center(
                          child: Text(_brands[i],
                              style: TextStyle(
                                  color: sel ? Colors.white : Colors.grey,
                                  fontSize: 13)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            // Count
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 2),
                child: Text('${items.length} items',
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ),
            ),
            // Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => _BagCard(
                    bag: items[i],
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.productDetail,
                      arguments: ProductDetailArgs(
                        imageUrl: items[i].imageSource,
                        name: items[i].name,
                        brand: items[i].brand,
                        price: items[i].price.toDouble(),
                      ),
                    ),
                  ),
                  childCount: items.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.72,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
          ],
        ),
      ),
    );
  }
}

// ── Bag Card ─────────────────────────────────

class _BagCard extends StatelessWidget {
  final _BagProduct bag;
  final VoidCallback onTap;
  const _BagCard({required this.bag, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    bag.imageSource,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: bag.bg,
                        child: Center(
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: bag.accent),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => Container(
                      color: bag.bg,
                      child: Center(
                        child: Icon(Icons.shopping_bag_outlined,
                            size: 40, color: bag.accent),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8, right: 8,
                    child: Container(
                      width: 28, height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.favorite_border,
                          color: Colors.red, size: 16),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bag.brand,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  const SizedBox(height: 2),
                  Text(bag.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text('\$${bag.price}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
