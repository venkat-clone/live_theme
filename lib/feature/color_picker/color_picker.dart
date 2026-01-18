import 'package:live_theme/feature/screen_wrapper/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class ColorPicker extends StatefulWidget {
  const ColorPicker({
    super.key,
    required this.onChanged,
    this.value,
    required this.label,
  });

  final ValueChanged<Color?> onChanged;
  final Color? value;
  final String label;

  @override
  State<ColorPicker> createState() => _ColorPickerState();
}

class _ColorPickerState extends State<ColorPicker> {
  Color? _value;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  void didUpdateWidget(covariant ColorPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _value = widget.value;
    }
  }

  @override
  void dispose() {
    _hideOverlay();
    super.dispose();
  }

  String _colorToHex(Color? color) {
    if (color == null) return 'TRANSPARENT';
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
  }

  void _toggleOverlay() {
    if (_overlayEntry == null) {
      _showOverlay();
    } else {
      _hideOverlay();
    }
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _showOverlay() {
    final overlay = Overlay.of(context);

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _hideOverlay,
              child: Container(color: Colors.transparent),
            ),
          ),
          CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomLeft,
            followerAnchor: Alignment.topLeft,
            offset: const Offset(0, 8),
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(12),
              clipBehavior: Clip.antiAlias,
              color: Colors.white,
              child: TapRegion(
                onTapOutside: (_) => _hideOverlay(),
                child: FigmaColorPickerContent(
                  initialColor: _value ?? Colors.black,
                  label: widget.label,
                  onChanged: (color) {
                    setState(() {
                      _value = color;
                    });
                    widget.onChanged(color);
                  },
                  onClose: _hideOverlay,
                ),
              ),
            ),
          ),
        ],
      ),
    );
    overlay.insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = _value ?? Colors.black;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            text: widget.label.toUpperCase(),
            color: const Color(0xFF6B7280), // Slate 500
          ),
          const SizedBox(height: 8),
          CompositedTransformTarget(
            link: _layerLink,
            child: InkWell(
              onTap: _toggleOverlay,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB), // Gray 50
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE5E7EB)), // Gray 200
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: _value == null ? Colors.transparent : currentColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          if (_value != null)
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: _value == null
                          ? const Center(
                              child: Icon(Icons.close, size: 12, color: Colors.grey),
                            )
                          : null,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _colorToHex(_value),
                      style: const TextStyle(
                        color: Color(0xFF1F2937), // Gray 900
                        fontSize: 14,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.color_lens_outlined,
                      color: Color(0xFF9CA3AF),
                      size: 22,
                    ),
                    if (_value != null) ...[
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _value = null;
                          });
                          widget.onChanged(null);
                        },
                        child: const Icon(
                          Icons.refresh,
                          color: Color(0xFF9CA3AF),
                          size: 22,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FigmaColorPickerContent extends StatefulWidget {
  const FigmaColorPickerContent({
    super.key,
    required this.initialColor,
    required this.label,
    required this.onChanged,
    required this.onClose,
  });

  final Color initialColor;
  final String label;
  final ValueChanged<Color> onChanged;
  final VoidCallback onClose;

  @override
  State<FigmaColorPickerContent> createState() => _FigmaColorPickerContentState();
}

class _FigmaColorPickerContentState extends State<FigmaColorPickerContent> {
  late ValueNotifier<HSVColor> _hsvColorNotifier;
  late TextEditingController _hexController;

  @override
  void initState() {
    super.initState();
    _hsvColorNotifier = ValueNotifier(HSVColor.fromColor(widget.initialColor));
    _hexController = TextEditingController(text: _colorToHex(widget.initialColor));

    _hsvColorNotifier.addListener(() {
      final color = _hsvColorNotifier.value.toColor();
      final hex = _colorToHex(color);
      if (_hexController.text.toUpperCase() != hex) {
        _hexController.text = hex;
      }
      widget.onChanged(color);
    });
  }

  @override
  void dispose() {
    _hsvColorNotifier.dispose();
    _hexController.dispose();
    super.dispose();
  }

  String _colorToHex(Color color) {
    return color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(text: widget.label.toUpperCase()),
              IconButton(
                icon: const Icon(Icons.close, size: 20),
                onPressed: widget.onClose,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Optimized Saturation-Value Box
          AspectRatio(
            aspectRatio: 1,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return GestureDetector(
                  onPanUpdate: (details) {
                    final s = (details.localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0);
                    final v = (1.0 - details.localPosition.dy / constraints.maxHeight).clamp(0.0, 1.0);
                    _hsvColorNotifier.value = _hsvColorNotifier.value.withSaturation(s).withValue(v);
                  },
                  onPanStart: (details) {
                    final s = (details.localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0);
                    final v = (1.0 - details.localPosition.dy / constraints.maxHeight).clamp(0.0, 1.0);
                    _hsvColorNotifier.value = _hsvColorNotifier.value.withSaturation(s).withValue(v);
                  },
                  child: ValueListenableBuilder(
                    valueListenable: _hsvColorNotifier,
                    builder: (context, hsv, child) {
                      return RepaintBoundary(
                        child: CustomPaint(
                          painter: SVPainter(hsv),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // Optimized Hue Slider
          SizedBox(
            height: 12,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return GestureDetector(
                  onPanUpdate: (details) {
                    final h = (details.localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0) * 360.0;
                    _hsvColorNotifier.value = _hsvColorNotifier.value.withHue(h);
                  },
                  onPanStart: (details) {
                    final h = (details.localPosition.dx / constraints.maxWidth).clamp(0.0, 1.0) * 360.0;
                    _hsvColorNotifier.value = _hsvColorNotifier.value.withHue(h);
                  },
                  child: ValueListenableBuilder(
                    valueListenable: _hsvColorNotifier,
                    builder: (context, hsv, child) {
                      return RepaintBoundary(
                        child: CustomPaint(
                          painter: HuePainter(hsv.hue),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // Optimized Color Preview and Hex Input
          ValueListenableBuilder(
            valueListenable: _hsvColorNotifier,
            builder: (context, hsv, child) {
              final color = hsv.toColor();
              return Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: [
                          const Text("#", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(width: 4),
                          Expanded(
                            child: TextField(
                              controller: _hexController,
                              style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onSubmitted: (val) {
                                try {
                                  final color = Color(int.parse("FF$val", radix: 16));
                                  _hsvColorNotifier.value = HSVColor.fromColor(color);
                                } catch (_) {}
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    alignment: Alignment.center,
                    child: const Text("100%", style: TextStyle(fontSize: 12)),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class SVPainter extends CustomPainter {
  final HSVColor hsvColor;

  SVPainter(this.hsvColor);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    
    // Background gradient based on Hue
    final gradientH = LinearGradient(
      colors: [Colors.white, HSVColor.fromAHSV(1.0, hsvColor.hue, 1.0, 1.0).toColor()],
    );
    final gradientV = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.transparent, Colors.black],
    );

    canvas.drawRect(rect, Paint()..shader = gradientH.createShader(rect));
    canvas.drawRect(rect, Paint()..shader = gradientV.createShader(rect)..blendMode = BlendMode.multiply);

    // Cursor
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final cursorPosition = Offset(
      hsvColor.saturation * size.width,
      (1.0 - hsvColor.value) * size.height,
    );

    canvas.drawCircle(cursorPosition, 6, paint);
    canvas.drawCircle(
        cursorPosition, 6, Paint()..color = Colors.black.withOpacity(0.2)..style = PaintingStyle.stroke..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(SVPainter oldDelegate) => oldDelegate.hsvColor != hsvColor;
}

class HuePainter extends CustomPainter {
  final double hue;

  HuePainter(this.hue);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final List<Color> colors = [
      const Color(0xFFFF0000),
      const Color(0xFFFFFF00),
      const Color(0xFF00FF00),
      const Color(0xFF00FFFF),
      const Color(0xFF0000FF),
      const Color(0xFFFF00FF),
      const Color(0xFFFF0000),
    ];
    final gradient = LinearGradient(colors: colors);

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)), paint);

    // Thumb
    final thumbPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final x = (hue / 360.0) * size.width;
    canvas.drawCircle(Offset(x, size.height / 2), 6, thumbPaint);
    canvas.drawCircle(
        Offset(x, size.height / 2), 6, Paint()..color = Colors.black.withOpacity(0.2)..style = PaintingStyle.stroke..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(HuePainter oldDelegate) => oldDelegate.hue != hue;
}
