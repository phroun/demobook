import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final int rating;
  final int maxRating;
  final double size;
  final Color filledColor;
  final Color emptyColor;
  final ValueChanged<int>? onRatingChanged;
  final bool readOnly;

  const StarRating({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.size = 24,
    this.filledColor = Colors.amber,
    this.emptyColor = Colors.grey,
    this.onRatingChanged,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxRating, (index) {
        final isFilled = index < rating;
        return GestureDetector(
          onTap: readOnly ? null : () => onRatingChanged?.call(index + 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Icon(
              isFilled ? Icons.star : Icons.star_border,
              size: size,
              color: isFilled ? filledColor : emptyColor,
            ),
          ),
        );
      }),
    );
  }
}

class FriendRating extends StatelessWidget {
  final int rating;
  final ValueChanged<int>? onRatingChanged;
  final bool readOnly;
  final double size;

  const FriendRating({
    super.key,
    required this.rating,
    this.onRatingChanged,
    this.readOnly = false,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return StarRating(
      rating: rating,
      maxRating: 5,
      size: size,
      filledColor: Colors.green,
      emptyColor: Colors.grey.shade300,
      onRatingChanged: onRatingChanged,
      readOnly: readOnly,
    );
  }
}

class EnemyRating extends StatelessWidget {
  final int rating;
  final ValueChanged<int>? onRatingChanged;
  final bool readOnly;
  final double size;

  const EnemyRating({
    super.key,
    required this.rating,
    this.onRatingChanged,
    this.readOnly = false,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final isFilled = index < rating;
        return GestureDetector(
          onTap: readOnly ? null : () => onRatingChanged?.call(index + 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Icon(
              isFilled ? Icons.whatshot : Icons.whatshot_outlined,
              size: size,
              color: isFilled ? Colors.red : Colors.grey.shade300,
            ),
          ),
        );
      }),
    );
  }
}
