import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';

class SearchBox extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;

  const SearchBox({
    super.key,
    this.hint = 'Search',
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9E3F6)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: subColor, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: const TextStyle(
                color: textColor,
                fontSize: 12,
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(
                  color: Color(0xFFB3A9D3),
                  fontSize: 12,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}