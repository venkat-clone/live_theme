import 'package:app_demo/feature/screen_wrapper/widgets/theme_editor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/theme_cubit.dart';

class ScreenWrapperWidget extends StatelessWidget {
  const ScreenWrapperWidget(this.app, {super.key});

  final Widget Function(ThemeData? theme) app;

  static const List<Map<String, dynamic>> devicePresets = [
    {"name": "iPhone 13", "width": 390.0, "height": 844.0, "icon": Icons.smartphone},
    {"name": "Pixel 9", "width": 412.0, "height": 915.0, "icon": Icons.smartphone},
    {"name": "Samsung S25", "width": 360.0, "height": 800.0, "icon": Icons.smartphone},
    {"name": "iPhone 6s", "width": 375.0, "height": 667.0, "icon": Icons.smartphone},
    {"name": "iPad Pro", "width": 1024.0, "height": 1366.0, "icon": Icons.tablet_mac},
    {"name": "Desktop", "width": 1440.0, "height": 900.0, "icon": Icons.desktop_windows},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFFF3F4F6),
          fontFamily: 'Inter',
        ),
        home: Scaffold(
          body: BlocBuilder<ThemeCubit, ThemeCubitState>(
            builder: (context, state) {
              final cubit = context.read<ThemeCubit>();
              return Column(
                children: [
                  // Header
                  Container(
                    height: 64,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6366F1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.auto_awesome_mosaic, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          "Theme Designer",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827)),
                        ),
                        const Text(
                          " Pro",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF6366F1)),
                        ),
                        const Spacer(),
                        const Icon(Icons.dark_mode_outlined, color: Color(0xFF6B7280), size: 20),
                        const SizedBox(width: 24),
                        const VerticalDivider(indent: 20, endIndent: 20, color: Color(0xFFE5E7EB)),
                        const SizedBox(width: 24),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.file_upload_outlined, size: 18),
                          label: const Text("Export JSON"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6366F1),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Body
                  Expanded(
                    child: Row(
                      children: [
                        // Sidebar
                        Container(
                          width: 360,
                          color: Colors.white,
                          child: Column(
                            children: [
                              const Expanded(child: ThemeEditor()),
                              // Sidebar Bottom Buttons
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () {},
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                        ),
                                        child: const Text("Reset", style: TextStyle(color: Color(0xFF374151))),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFF111827),
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          padding: const EdgeInsets.symmetric(vertical: 16),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                        ),
                                        child: const Text("Save Preset"),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Main Content (Preview)
                        Expanded(
                          child: Stack(
                            children: [
                              Column(
                                children: [
                                  // Status Bar
                                  Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(20),
                                            boxShadow: [
                                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
                                            ],
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
                                              ),
                                              const SizedBox(width: 8),
                                              const Text(
                                                "LIVE PREVIEW",
                                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF6B7280), letterSpacing: 0.5),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Device Preview
                                  Expanded(
                                    child: Center(
                                      child: SingleChildScrollView(
                                        padding: const EdgeInsets.all(40),
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                          width: state.deviceWidth,
                                          height: state.deviceHeight,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(40),
                                            border: Border.all(color: const Color(0xFF111827), width: 8),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(0.1),
                                                blurRadius: 40,
                                                offset: const Offset(0, 20),
                                              ),
                                            ],
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(32),
                                            child: app(state.theme.data),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Device Switcher
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 24.0),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
                                        ],
                                      ),
                                      child: IntrinsicHeight(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            PopupMenuButton<Map<String, dynamic>>(
                                              offset: const Offset(0, -250),
                                              tooltip: "Device Presets",
                                              icon: Icon(Icons.devices, color: Colors.grey.shade600, size: 20),
                                              onSelected: (preset) {
                                                cubit.updateDeviceSize(
                                                  width: preset["width"],
                                                  height: preset["height"],
                                                );
                                              },
                                              itemBuilder: (context) => devicePresets.map((preset) {
                                                return PopupMenuItem<Map<String, dynamic>>(
                                                  value: preset,
                                                  child: Row(
                                                    children: [
                                                      Icon(preset["icon"], size: 18, color: Colors.grey.shade700),
                                                      const SizedBox(width: 12),
                                                      Text(preset["name"], style: const TextStyle(fontSize: 13)),
                                                      const Spacer(),
                                                      Text(
                                                        "${preset["width"].toInt()}x${preset["height"].toInt()}",
                                                        style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }).toList(),
                                            ),
                                            const VerticalDivider(width: 24, indent: 8, endIndent: 8, color: Color(0xFFE5E7EB)),
                                            _SizeInput(
                                              label: "W",
                                              value: state.deviceWidth,
                                              onChanged: (v) => cubit.updateDeviceSize(width: v),
                                            ),
                                            const SizedBox(width: 12),
                                            _SizeInput(
                                              label: "H",
                                              value: state.deviceHeight,
                                              onChanged: (v) => cubit.updateDeviceSize(height: v),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              // Floating Inspected Layer
                              Positioned(
                                top: 40,
                                right: 40,
                                child: Container(
                                  width: 200,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Row(
                                        children: [
                                          Text(
                                            "INSPECTED LAYER",
                                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF9CA3AF)),
                                          ),
                                          Spacer(),
                                          Icon(Icons.info_outline, size: 14, color: Color(0xFF6366F1)),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      const Text("AppBar", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                      const Text("class: CustomAppBar", style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                                      const SizedBox(height: 16),
                                      Row(
                                        children: [
                                          const Text("Contrast Ratio", style: TextStyle(fontSize: 11, color: Color(0xFF374151))),
                                          const Spacer(),
                                          const Text("9.2:1 AAA", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF10B981))),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      LinearProgressIndicator(
                                        value: 0.9,
                                        backgroundColor: const Color(0xFFF3F4F6),
                                        color: const Color(0xFF10B981),
                                        borderRadius: BorderRadius.circular(4),
                                        minHeight: 6,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DeviceIcon extends StatelessWidget {
  const _DeviceIcon({required this.icon, this.isActive = false, required this.onTap});
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF6366F1).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: isActive ? const Color(0xFF6366F1) : const Color(0xFF9CA3AF)),
      ),
    );
  }
}

class _SizeInput extends StatefulWidget {
  const _SizeInput({required this.label, required this.value, required this.onChanged});
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<_SizeInput> createState() => _SizeInputState();
}

class _SizeInputState extends State<_SizeInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value.toInt().toString());
  }

  @override
  void didUpdateWidget(_SizeInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      final newText = widget.value.toInt().toString();
      if (_controller.text != newText) {
        _controller.text = newText;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF9CA3AF))),
        const SizedBox(width: 6),
        Container(
          width: 55,
          height: 28,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(4),
          ),
          child: TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 6),
            ),
            onSubmitted: (val) {
              final newValue = double.tryParse(val);
              if (newValue != null) {
                widget.onChanged(newValue);
              }
            },
          ),
        ),
      ],
    );
  }
}
