import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/movie.dart';
import '../cubit/movie_detail_cubit.dart';
import '../cubit/movie_detail_state.dart';
import '../widgets/video_player_dialog.dart';

class MovieDetailPage extends StatelessWidget {
  final Movie movie;

  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MovieDetailCubit>()..fetchMovieDetail(movie.id),
      child: BlocListener<MovieDetailCubit, MovieDetailState>(
        listenWhen: (previous, current) =>
            previous.trailerStatus != current.trailerStatus,
        listener: (context, state) {
          if (state.trailerStatus == TrailerStatus.success &&
              state.trailerKey != null) {
            // Show Full Screen Player
            showDialog(
              context: context,
              useSafeArea: false,
              builder: (_) => VideoPlayerDialog(videoKey: state.trailerKey!),
            );
          } else if (state.trailerStatus == TrailerStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Error loading trailer'),
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: BlocBuilder<MovieDetailCubit, MovieDetailState>(
            builder: (context, state) {
              final currentMovie = state.movie ?? movie;
              final images = state.images;

              return SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 30.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Image Section
                    Stack(
                      children: [
                        Container(
                          height: 450.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: CachedNetworkImageProvider(
                                '${ApiConstants.imageBaseUrl}${currentMovie.posterPath}',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.1),
                                  Colors.black.withValues(alpha: 0.8),
                                ],
                                stops: const [0.5, 0.7, 1.0],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 50.h,
                          left: 20.w,
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () => context.pop(),
                                icon: Icon(
                                  Icons.arrow_back_ios,
                                  color: AppColors.white,
                                  size: 20.sp,
                                ),
                              ),
                              Text(
                                'Watch',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Title Overlay
                        Positioned(
                          bottom: 180.h,
                          left: 20.w,
                          right: 20.w,
                          child: Center(
                            child: Text(
                              currentMovie.title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Serif',
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 30.h,
                          left: 0,
                          right: 0,
                          child: Column(
                            children: [
                              Text(
                                currentMovie.releaseDate,
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 15.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 40.w),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50.h,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          context.push(
                                            '/movie/${currentMovie.id}/tickets',
                                            extra: currentMovie,
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.lightBlue,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Get Tickets',
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10.h),
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50.h,
                                      child: OutlinedButton.icon(
                                        onPressed: () {
                                          context
                                              .read<MovieDetailCubit>()
                                              .watchTrailer(currentMovie.id);
                                        },
                                        icon:
                                            state.trailerStatus ==
                                                TrailerStatus.loading
                                            ? SizedBox(
                                                width: 20.sp,
                                                height: 20.sp,
                                                child:
                                                    const CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: AppColors.white,
                                                    ),
                                              )
                                            : Icon(
                                                Icons.play_arrow,
                                                color: AppColors.white,
                                                size: 20.sp,
                                              ),
                                        label: Text(
                                          'Watch Trailer',
                                          style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          side: const BorderSide(
                                            color: AppColors.lightBlue,
                                            width: 2,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                          ),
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
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 20.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (currentMovie.genres.isNotEmpty) ...[
                            Text(
                              'Genres',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textBlack,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Wrap(
                              spacing: 10.w,
                              runSpacing: 10.h,
                              children: currentMovie.genres.map((genre) {
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 15.w,
                                    vertical: 5.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightBlue, // Simplified
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Text(
                                    genre,
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            SizedBox(height: 20.h),
                            Divider(color: Colors.grey.withValues(alpha: 0.3)),
                            SizedBox(height: 20.h),
                          ],
                          Text(
                            'Overview',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textBlack,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            currentMovie.overview,
                            style: TextStyle(
                              fontSize: 14.sp,
                              height: 1.5,
                              color: AppColors.grey,
                            ),
                          ),

                          if (images.isNotEmpty) ...[
                            SizedBox(height: 20.h),
                            Text(
                              'Gallery',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textBlack,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            SizedBox(
                              height: 100.h,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: images.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(width: 10.w),
                                itemBuilder: (context, index) {
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          '${ApiConstants.imageBaseUrl}${images[index]}',
                                      width: 160.w,
                                      fit: BoxFit.cover,
                                      placeholder: (_, __) =>
                                          Container(color: Colors.grey[200]),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
