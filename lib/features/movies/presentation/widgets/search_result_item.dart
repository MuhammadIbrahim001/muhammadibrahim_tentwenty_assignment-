import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/movie.dart';

class SearchResultItem extends StatelessWidget {
  final Movie movie;

  const SearchResultItem({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/movie/${movie.id}', extra: movie);
      },
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: CachedNetworkImage(
              imageUrl: '${ApiConstants.imageBaseUrl}${movie.posterPath}',
              width: 130.w,
              height: 100.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  color: Colors.white,
                  width: 130.w,
                  height: 100.h,
                ),
              ),
              errorWidget: (context, url, error) =>
                  Container(width: 130.w, height: 100.h, color: Colors.grey),
            ),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack,
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  movie.genre,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.grey),
                ),
              ],
            ),
          ),
          Icon(Icons.more_horiz, color: AppColors.lightBlue, size: 24.sp),
        ],
      ),
    );
  }
}
