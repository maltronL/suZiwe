import 'package:flutter/material.dart';
import '../../app/theme.dart';

class CustomFabMenu extends StatefulWidget {
  final List<CustomFabMenuItem> items;

  const CustomFabMenu({
    super.key,
    required this.items,
  });

  @override
  State<CustomFabMenu> createState() => _CustomFabMenuState();
}

class _CustomFabMenuState extends State<CustomFabMenu>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_isOpen) ...[
          ...widget.items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return _buildFabItem(item, index);
          }),
          const SizedBox(height: 16),
        ],
        FloatingActionButton(
          onPressed: _toggleMenu,
          backgroundColor: AppTheme.primaryColor,
          child: AnimatedIcon(
            icon: AnimatedIcons.menu_close,
            progress: _controller,
          ),
        ),
      ],
    );
  }

  Widget _buildFabItem(CustomFabMenuItem item, int index) {
    final animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * 0.1,
          (index + 1) * 0.1,
          curve: Curves.easeOut,
        ),
      ),
    );

    return ScaleTransition(
      scale: animation,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.small(
            onPressed: () {
              _toggleMenu();
              item.onTap();
            },
            backgroundColor: item.color ?? AppTheme.secondaryColor,
            child: Icon(item.icon),
          ),
          if (item.label != null) ...[
            const SizedBox(height: 4),
            Text(
              item.label!,
              style: const TextStyle(fontSize: 12),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class CustomFabMenuItem {
  final IconData icon;
  final String? label;
  final VoidCallback onTap;
  final Color? color;

  CustomFabMenuItem({
    required this.icon,
    this.label,
    required this.onTap,
    this.color,
  });
} 