import 'package:flutter/material.dart';
import 'package:plant_app/constant/constants.dart';

class QRScannerOverlay extends StatelessWidget {
  const QRScannerOverlay({
    super.key,
    required this.overlayColour,
  });

  final Color overlayColour;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    final double scanArea = (size.width < 400 || size.height < 600)
        ? size.width * 0.7
        : size.width * 0.6;

    return Stack(
      children: [
        ColorFiltered(
          colorFilter: ColorFilter.mode(overlayColour, BlendMode.srcOut),
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Colors.red,
                  backgroundBlendMode: BlendMode.dstOut,
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Container(
                  height: scanArea,
                  width: scanArea,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),

        Align(
          alignment: Alignment.center,
          child: AnimatedScannerBorder(
            scanArea: scanArea + 25,
          ),
        ),

        Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: scanArea,
            height: scanArea,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: const _ScanLineAnimation(),
            ),
          ),
        ),

        Align(
          alignment: Alignment.center,
          child: _CornerDots(
            scanArea: scanArea,
          ),
        ),
      ],
    );
  }
}

class AnimatedScannerBorder extends StatefulWidget {
  final double scanArea;

  const AnimatedScannerBorder({
    super.key,
    required this.scanArea,
  });

  @override
  State<AnimatedScannerBorder> createState() => _AnimatedScannerBorderState();
}

class _AnimatedScannerBorderState extends State<AnimatedScannerBorder>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          foregroundPainter: BorderPainter(
            opacity: _animation.value,
          ),
          child: SizedBox(
            width: widget.scanArea,
            height: widget.scanArea,
          ),
        );
      },
    );
  }
}

class _ScanLineAnimation extends StatefulWidget {
  const _ScanLineAnimation();

  @override
  State<_ScanLineAnimation> createState() => _ScanLineAnimationState();
}

class _ScanLineAnimationState extends State<_ScanLineAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // اصلاح: استفاده از controller.value به جای Animation<Offset>
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final progress = _controller.value;
        return FractionallySizedBox(
          widthFactor: 1.0,
          child: Align(
            alignment: Alignment(0, progress * 2 - 1),
            child: Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Constants.primaryColor.withOpacity(0.0),
                    Constants.primaryColor.withOpacity(0.8),
                    Constants.primaryColor.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CornerDots extends StatelessWidget {
  final double scanArea;

  const _CornerDots({required this.scanArea});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: scanArea,
      height: scanArea,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: _buildDot(),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: _buildDot(),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: _buildDot(),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: _buildDot(),
          ),
        ],
      ),
    );
  }

  Widget _buildDot() {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Constants.primaryColor,
        shape: BoxShape.circle,
      ),
    );
  }
}

class BorderPainter extends CustomPainter {
  final double opacity;

  BorderPainter({this.opacity = 1.0});

  @override
  void paint(Canvas canvas, Size size) {
    const double width = 4.0;
    const double radius = 20.0;
    const double tRadius = 3 * radius;

    final Rect rect = Rect.fromLTWH(
      width,
      width,
      size.width - 2 * width,
      size.height - 2 * width,
    );

    final RRect rrect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(radius),
    );

    final Rect clippingRect0 = Rect.fromLTWH(0, 0, tRadius, tRadius);
    final Rect clippingRect1 = Rect.fromLTWH(
      size.width - tRadius,
      0,
      tRadius,
      tRadius,
    );
    final Rect clippingRect2 = Rect.fromLTWH(
      0,
      size.height - tRadius,
      tRadius,
      tRadius,
    );
    final Rect clippingRect3 = Rect.fromLTWH(
      size.width - tRadius,
      size.height - tRadius,
      tRadius,
      tRadius,
    );

    final Path path = Path()
      ..addRect(clippingRect0)
      ..addRect(clippingRect1)
      ..addRect(clippingRect2)
      ..addRect(clippingRect3);

    canvas.clipPath(path);

    canvas.drawRRect(
      rrect,
      Paint()
        ..color = Colors.white.withOpacity(opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = width,
    );
  }

  @override
  bool shouldRepaint(BorderPainter oldDelegate) {
    return oldDelegate.opacity != opacity;
  }
}