import 'package:flutter/material.dart';

class FancyButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const FancyButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<FancyButton> createState() => _FancyButtonState();
}

class _FancyButtonState extends State<FancyButton> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          decoration: BoxDecoration(
            color: hover ? Colors.black : Colors.transparent,
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.centerLeft,
            children: [
              // before line
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                left: 24,
                top: 22,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: hover ? 15 : 25,
                  height: 2,
                  color: hover ? Colors.white : Colors.black,
                ),
              ),

              // top key
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                left: hover ? -2 : 10,
                top: -2,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: hover ? 0 : 25,
                  height: 2,
                  color: const Color(0xFFE8E8E8),
                ),
              ),

              // bottom keys
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                right: hover ? 0 : 30,
                bottom: -2,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: hover ? 0 : 25,
                  height: 2,
                  color: const Color(0xFFE8E8E8),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                right: hover ? 0 : 10,
                bottom: -2,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: hover ? 0 : 10,
                  height: 2,
                  color: const Color(0xFFE8E8E8),
                ),
              ),

              // text
              AnimatedPadding(
                duration: const Duration(milliseconds: 300),
                padding: EdgeInsets.only(left: hover ? 24 : 32),
                child: Text(
                  widget.text.toUpperCase(),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: hover ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}