import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_colors.dart';

class LoadingShimmer extends StatelessWidget {
  const LoadingShimmer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.grey300,
      highlightColor: AppColors.grey100,
      child: child,
    );
  }
}

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  final double? width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}

class ProjectCardShimmer extends StatelessWidget {
  const ProjectCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingShimmer(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.grey100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const ShimmerBox(width: 60, height: 22, borderRadius: 20),
                const SizedBox(width: 8),
                const ShimmerBox(width: 40, height: 22, borderRadius: 20),
              ],
            ),
            const SizedBox(height: 10),
            const ShimmerBox(width: double.infinity, height: 18),
            const SizedBox(height: 6),
            const ShimmerBox(width: 200, height: 14),
            const SizedBox(height: 12),
            Row(
              children: [
                const ShimmerBox(width: 32, height: 32, borderRadius: 16),
                const SizedBox(width: 8),
                const ShimmerBox(width: 100, height: 14),
                const Spacer(),
                const ShimmerBox(width: 80, height: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
