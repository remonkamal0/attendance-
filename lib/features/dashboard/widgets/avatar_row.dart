import 'package:flutter/material.dart';

class AvatarRow extends StatelessWidget {
  final List<String> urls;
  final double radius;
  final int? maxVisible; // لو حابب تقطع وتعرض +N

  const AvatarRow({
    super.key,
    required this.urls,
    this.radius = 18,
    this.maxVisible,
  });

  @override
  Widget build(BuildContext context) {
    final visible = (maxVisible != null && maxVisible! < urls.length)
        ? urls.take(maxVisible!).toList()
        : urls;

    final overflowCount = (maxVisible != null && maxVisible! < urls.length)
        ? urls.length - maxVisible!
        : 0;

    return SizedBox(
      height: radius * 2,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: visible.length + (overflowCount > 0 ? 1 : 0),
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          // آخر عنصر: +N
          if (overflowCount > 0 && index == visible.length) {
            return CircleAvatar(
              radius: radius,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: radius - 2,
                backgroundColor: Colors.black12,
                child: Text(
                  '+$overflowCount',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            );
          }

          final url = visible[index];
          return CircleAvatar(
            radius: radius,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: radius - 2,
              backgroundImage: NetworkImage(url),
            ),
          );
        },
      ),
    );
  }
}
