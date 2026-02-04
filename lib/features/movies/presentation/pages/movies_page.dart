import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../injection_container.dart';
import '../cubit/movies_cubit.dart';
import '../cubit/movies_state.dart';
import '../widgets/movie_card.dart';
import '../widgets/movie_card_shimmer.dart';

class MoviesPage extends StatelessWidget {
  const MoviesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MoviesCubit>()..fetchUpcomingMovies(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          title: Text(
            AppStrings.watch,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textBlack,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                context.push('/watch/search');
              },
              icon: Icon(
                Icons.search,
                color: AppColors.searchIcon,
                size: 24.sp,
              ),
            ),
          ],
        ),
        body: BlocBuilder<MoviesCubit, MoviesState>(
          builder: (context, state) {
            if (state is MoviesLoading) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: ListView.builder(
                  padding: EdgeInsets.only(top: 10.h, bottom: 20.h),
                  itemCount: 5, // Show 5 shimmer items
                  itemBuilder: (context, index) {
                    return const MovieCardShimmer();
                  },
                ),
              );
            } else if (state is MoviesLoaded) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: ListView.builder(
                  padding: EdgeInsets.only(top: 10.h, bottom: 20.h),
                  itemCount: state.movies.length,
                  itemBuilder: (context, index) {
                    final movie = state.movies[index];
                    return MovieCard(movie: movie);
                  },
                ),
              );
            } else if (state is MoviesError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
