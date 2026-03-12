import 'package:flutter/widgets.dart';

class GlowingContainer extends StatefulWidget {
  final int? duration;
  final double? height;
  final double? width;
  final Color? color;
  final BoxShape? shape;
  final double? blurRadius;
  final double? spreadRadius;

  const GlowingContainer({
    super.key,
    this.duration = 2,
    this.height = 150,
    this.width = 150,
    this.color = const Color(0xFFFFBC04),
    this.shape = BoxShape.circle,
    this.blurRadius = 40,
    this.spreadRadius = 20,
  });

  @override
  State<GlowingContainer> createState() => _GlowingContainerState();
}

class _GlowingContainerState extends State<GlowingContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.duration!),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            shape: widget.shape!,
            boxShadow: [
              BoxShadow(
                color: widget.color!.withValues(alpha: 0.4 * _controller.value),
                blurRadius: widget.blurRadius! * _controller.value,
                spreadRadius: widget.spreadRadius! * _controller.value,
              ),
            ],
          ),
        );
      },
    );
  }
}
