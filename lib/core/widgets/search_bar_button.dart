import 'package:flutter/material.dart';

import '../../features/search/search_screen.dart';

/// A tappable search bar that opens the full-screen search page.
/// Drop this anywhere instead of a plain Container search mockup.
class SearchBarButton extends StatelessWidget {
  final String hint;

  const SearchBarButton({super.key, this.hint = 'Search...'});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => SearchScreen(hint: hint)),
      ),
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            const Icon(Icons.search, color: Colors.grey, size: 20),
            const SizedBox(width: 6),
            Text(
              hint,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
