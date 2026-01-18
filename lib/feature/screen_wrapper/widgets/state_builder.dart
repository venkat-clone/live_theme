import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/feature/screen_wrapper/widgets/class_base_builder.dart';
import 'package:flutter/material.dart';

class StateBuilder extends StatelessWidget {
  const StateBuilder({
    super.key,
    required this.state,
    required this.onChanged,
    this.searchQuery = "",
    this.isRoot = false
  });

  final ThemeState state;
  final ValueChanged<DataClass?> onChanged;
  final String searchQuery;

  final bool isRoot;

  bool _matchesSearch(String key, DataClass data) {
    if (searchQuery.isEmpty) return true;
    if (key.toLowerCase().contains(searchQuery)) return true;
    
    if (data is ThemeState) {
      return data.childStates.keys.any((childKey) => 
        childKey.toLowerCase().contains(searchQuery.toLowerCase()));
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("StateBuilder: rebuilding the State");

    final filteredKeys = state.childStates.keys.where((key) {
      return _matchesSearch(key, state.childStates[key]!);
    }).toList();


    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: 500
      ),
      child: ListView(

        children: filteredKeys.map<Widget>((key) {
          final childState = state.childStates[key]!;

          if (childState is! ThemeState) {
            return ClassBaseBuilder(
              onChanged: (newValue) => onChanged(state.updateChild(key, newValue)),
              name: key,
              child: childState,
            );
          }

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                initiallyExpanded: searchQuery.isNotEmpty,
                maintainState: true,
                tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(Icons.layers_outlined, size: 18, color: Color(0xFF6366F1)),
                ),
                title: Text(
                  key,
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 12),
                    child: StateBuilder(
                      state: childState,
                      // searchQuery: searchQuery,
                      onChanged: (newValue) => onChanged(state.updateChild(key, newValue)),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
