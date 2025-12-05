import 'package:flutter/material.dart';

class DTFToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool readOnly;

  const DTFToggle({
    super.key,
    required this.value,
    this.onChanged,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          value ? Icons.favorite : Icons.favorite_border,
          color: value ? Colors.pink : Colors.grey,
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          'DTF',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: value ? Colors.pink : Colors.grey,
          ),
        ),
        const Spacer(),
        if (!readOnly)
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.pink,
          ),
        if (readOnly)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: value ? Colors.pink : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              value ? 'Yes' : 'No',
              style: TextStyle(
                color: value ? Colors.white : Colors.grey.shade700,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }
}

class DTFBadge extends StatelessWidget {
  final bool isDTF;

  const DTFBadge({
    super.key,
    required this.isDTF,
  });

  @override
  Widget build(BuildContext context) {
    if (!isDTF) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.pink,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite, color: Colors.white, size: 12),
          SizedBox(width: 4),
          Text(
            'DTF',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
