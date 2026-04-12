import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget {
  final Function(String)? onChanged;
  final VoidCallback? onFilterTap;
  final TextEditingController? controller;
  final bool autoFocus;
  final bool readOnly;
  final VoidCallback? onTap;

  const SearchBarWidget({
    super.key,
    this.onChanged,
    this.onFilterTap,
    this.controller,
    this.autoFocus = false,
    this.readOnly = false,
    this.onTap,
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late TextEditingController _controller;
  bool isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade100;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
            ],
            border: Border.all(
              color: isFocused ? Theme.of(context).colorScheme.primary : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: isDark ? Colors.grey.shade400 : Colors.grey),

              const SizedBox(width: 4),

              // TEXT FIELD
              Expanded(
                child: Focus(
                  onFocusChange: (value) {
                    setState(() {
                      isFocused = value;
                    });
                  },
                  child: TextField(
                    controller: _controller,
                    onChanged: widget.onChanged,
                    autofocus: widget.autoFocus,
                    readOnly: widget.readOnly,
                    onTap: widget.onTap,
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(
                        color: isDark ? Colors.grey.shade500 : Colors.grey,
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      fillColor: Colors.transparent,
                      filled: false,
                    ),
                  ),
                ),
              ),

              // CLEAR BUTTON
              if (_controller.text.isNotEmpty && !widget.readOnly)
                GestureDetector(
                  onTap: () {
                    _controller.clear();
                  },
                  child: Icon(Icons.close, size: 18, color: Theme.of(context).colorScheme.onSurface),
                ),

              const SizedBox(width: 6),

              // FILTER ICON
              GestureDetector(
                onTap: widget.onFilterTap,
                child: Icon(Icons.tune, color: Theme.of(context).colorScheme.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}