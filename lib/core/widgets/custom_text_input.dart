import 'package:flutter/material.dart';

class CustomTextInput extends StatefulWidget {
  final String placeholder;
  final TextEditingController controller;
  final int maxLines;

  const CustomTextInput({
    super.key,
    required this.placeholder,
    required this.controller,
    this.maxLines = 1,
  });

  @override
  State<CustomTextInput> createState() => _CustomTextInputState();
}

class _CustomTextInputState extends State<CustomTextInput> {
  bool isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 5),
      child: Stack(
        children: [
          // Input field
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(5),
                topRight: Radius.circular(5),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF232323).withOpacity(0.3),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: widget.controller,
              maxLines: widget.maxLines,
              onTap: () => setState(() => isFocused = true),
              onTapOutside: (_) => setState(() => isFocused = false),
              style: const TextStyle(
                color: Color(0xFFE8E8E8),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: isFocused ? const Color(0xFF353535) : const Color(0xFF252525),
                hintText: widget.placeholder,
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.582),
                  fontSize: 14,
                ),
                contentPadding: const EdgeInsets.all(12),
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                  ),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                  ),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                  ),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          
          // Bottom border animation
          Positioned(
            bottom: -1,
            left: 0,
            right: 0,
            child: Container(
              height: 1,
              color: Colors.black.withOpacity(0.42),
            ),
          ),
          
          // Animated accent border
          Positioned(
            bottom: -1,
            left: 0,
            right: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 2,
              transform: Matrix4.identity()..scale(isFocused ? 1.0 : 0.0, 1.0),
              transformAlignment: Alignment.center,
              decoration: const BoxDecoration(
                color: Color(0xFFA3E583),
              ),
            ),
          ),
        ],
      ),
    );
  }
}