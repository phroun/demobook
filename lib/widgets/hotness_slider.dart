import 'package:flutter/material.dart';

class HotnessSlider extends StatelessWidget {
  final int value;
  final ValueChanged<int>? onChanged;
  final bool readOnly;

  const HotnessSlider({
    super.key,
    required this.value,
    this.onChanged,
    this.readOnly = false,
  });

  Color _getHotnessColor(int value) {
    if (value <= 3) return Colors.blue;
    if (value <= 5) return Colors.green;
    if (value <= 7) return Colors.orange;
    return Colors.red;
  }

  String _getHotnessLabel(int value) {
    if (value == 0) return 'Not Rated';
    if (value <= 2) return 'Meh';
    if (value <= 4) return 'Okay';
    if (value <= 6) return 'Attractive';
    if (value <= 8) return 'Hot';
    if (value <= 9) return 'Very Hot';
    return 'On Fire!';
  }

  @override
  Widget build(BuildContext context) {
    final color = _getHotnessColor(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.local_fire_department, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              'Hotness: $value/10',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              _getHotnessLabel(value),
              style: TextStyle(
                color: color,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        if (!readOnly)
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: color,
              thumbColor: color,
              overlayColor: color.withOpacity(0.2),
              inactiveTrackColor: Colors.grey.shade300,
            ),
            child: Slider(
              value: value.toDouble(),
              min: 0,
              max: 10,
              divisions: 10,
              label: value.toString(),
              onChanged: (newValue) => onChanged?.call(newValue.round()),
            ),
          ),
        if (readOnly)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: LinearProgressIndicator(
              value: value / 10,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}

class HotnessDisplay extends StatelessWidget {
  final int value;

  const HotnessDisplay({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(10, (index) {
        final isFilled = index < value;
        Color color;
        if (index < 3) {
          color = Colors.blue;
        } else if (index < 5) {
          color = Colors.green;
        } else if (index < 7) {
          color = Colors.orange;
        } else {
          color = Colors.red;
        }

        return Icon(
          isFilled ? Icons.local_fire_department : Icons.local_fire_department_outlined,
          size: 16,
          color: isFilled ? color : Colors.grey.shade300,
        );
      }),
    );
  }
}
