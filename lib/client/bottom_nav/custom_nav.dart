import 'package:flutter/material.dart';
import 'package:k99x/client/bottom_nav/bottom_navigation.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final List<BottomNavItemModel> items;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 55,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isSelected = selectedIndex == index;

          return Expanded(
            child: InkWell(
              onTap: () => onTap(index),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    right: index == items.length - 1
                        ? BorderSide.none
                        : const BorderSide(
                            color: Color(0xffE0E0E0),
                            width: 1,
                          ),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      size: 24,
                      color: isSelected
                          ? const Color(0xffD71920)
                          : const Color(0xff0B3A66),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w600,
                        color: isSelected
                            ? const Color(0xffD71920)
                            : const Color(0xff0B3A66),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
