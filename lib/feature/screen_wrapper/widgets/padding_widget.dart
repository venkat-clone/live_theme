import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/feature/screen_wrapper/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class PaddingWidget extends StatelessWidget {
  const PaddingWidget({
    super.key,
    required this.name,
    required this.child,
    required this.onChanged,
  });

  final String name;
  final EdgeInsetsGeometryState child;

  final ValueChanged<DataClass?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          TextWidget(text: name),

          Row(
            mainAxisSize: MainAxisSize.max,
            spacing: 16,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              Column(
                children: [
                  TextWidget(text: "R"),
                  TextField(
                    style: TextStyle(fontSize: 10),
                    decoration: InputDecoration(
                      alignLabelWithHint: true,
                      filled: true,
                        fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none
                      ),
                      constraints: BoxConstraints(maxWidth: 50, maxHeight: 30),
                    ),
                  ),
                ],
              ),

              Column(
                children: [
                  TextWidget(text: "R"),
                  TextField(
                    style: TextStyle(fontSize: 10),
                    decoration: InputDecoration(

                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.grey.shade200,
                       floatingLabelAlignment: FloatingLabelAlignment.center,
                      border: OutlineInputBorder(
                          borderSide: BorderSide.none
                      ),
                      constraints: BoxConstraints(maxWidth: 50, maxHeight: 30),
                    ),
                  ),
                ],
              ),

              Column(
                children: [
                  TextWidget(text: "R"),
                  TextField(
                    style: TextStyle(fontSize: 10),
                    decoration: InputDecoration(
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                          borderSide: BorderSide.none
                      ),
                      constraints: BoxConstraints(maxWidth: 50, maxHeight: 30),
                    ),
                  ),
                ],
              ),

              Column(
                children: [
                  TextWidget(text: "R"),
                  TextField(
                    style: TextStyle(fontSize: 10),
                    decoration: InputDecoration(
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                          borderSide: BorderSide.none
                      ),
                      constraints: BoxConstraints(maxWidth: 50, maxHeight: 30),
                    ),
                  ),
                ],
              ),

            ],
          ),
        ],
      ),
    );
  }
}
