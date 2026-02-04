import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/movie.dart';

class SelectDatePage extends StatefulWidget {
  final Movie movie;

  const SelectDatePage({super.key, required this.movie});

  @override
  State<SelectDatePage> createState() => _SelectDatePageState();
}

class _SelectDatePageState extends State<SelectDatePage> {
  int _selectedDateIndex = 0;
  int _selectedTimeIndex = 0;

  final List<String> _dates = ['5 Mar', '6 Mar', '7 Mar', '8 Mar', '9 Mar'];

  // Dummy data for hall options
  final List<Map<String, dynamic>> _halls = [
    {
      'time': '12:30',
      'name': 'Cinetech + Hall 1',
      'price': '50\$',
      'bonus': '2500 bonus',
    },
    {
      'time': '13:30',
      'name': 'Cinetech + Hall 2',
      'price': '75\$',
      'bonus': '3000 bonus',
    },
    {
      'time': '16:30',
      'name': 'Cinetech + Hall 3',
      'price': '60\$',
      'bonus': '2000 bonus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // F6F6FA
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColors.textBlack,
            size: 20.sp,
          ),
          onPressed: () => context.pop(),
        ),
        title: Column(
          children: [
            Text(
              widget.movie.title,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textBlack,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              widget.movie.releaseDate,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.lightBlue,
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Date',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
            ),
            SizedBox(height: 15.h),
            // Date Selector
            SizedBox(
              height: 35.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                scrollDirection: Axis.horizontal,
                itemCount: _dates.length,
                separatorBuilder: (context, index) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  final isSelected = _selectedDateIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDateIndex = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.lightBlue
                            : Colors.grey.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        _dates[index],
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppColors.white
                              : AppColors.textBlack,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 40.h),
            // Hall/Time List
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: SizedBox(
                height: 250.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _halls.length,
                  separatorBuilder: (context, index) => SizedBox(width: 10.w),
                  itemBuilder: (context, index) {
                    final isSelected = _selectedTimeIndex == index;
                    final hall = _halls[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTimeIndex = index;
                        });
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                hall['time'],
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textBlack,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                hall['name'],
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          Container(
                            width: 250.w,
                            height: 170.h,
                            padding: EdgeInsets.all(20.w),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.lightBlue
                                    : Colors.grey.shade300,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Mock Seat Map Visualization
                                Image.asset(
                                  'assets/images/seat_map_placeholder.png', // Fallback if no asset
                                  height: 100.h,
                                  errorBuilder: (context, error, stackTrace) {
                                    // Draw generic seat grid if image fails or not present
                                    return Column(
                                      children: [
                                        // Screen curve
                                        Container(
                                          height: 4.h,
                                          width: 150.w,
                                          margin: EdgeInsets.only(bottom: 10.h),
                                          decoration: BoxDecoration(
                                            border: Border(
                                              top: BorderSide(
                                                color: AppColors.lightBlue,
                                                width: 1,
                                              ),
                                            ),
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(100),
                                            ),
                                          ),
                                        ),
                                        // Seats grid
                                        Wrap(
                                          spacing: 4.w,
                                          runSpacing: 4.h,
                                          alignment: WrapAlignment.center,
                                          children: List.generate(
                                            40,
                                            (i) => Container(
                                              width: 4.w,
                                              height: 4.w,
                                              decoration: BoxDecoration(
                                                color: i % 5 == 0
                                                    ? AppColors.lightBlue
                                                    : Colors.grey.withValues(
                                                        alpha: 0.3,
                                                      ),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10.h),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: AppColors.grey,
                                fontSize: 12.sp,
                              ),
                              children: [
                                const TextSpan(text: 'From '),
                                TextSpan(
                                  text: hall['price'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textBlack,
                                  ),
                                ),
                                const TextSpan(text: ' or '),
                                TextSpan(
                                  text: hall['bonus'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textBlack,
                                  ),
                                ),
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
            const Spacer(),
            // Bottom Button
            Padding(
              padding: EdgeInsets.all(20.w),
              child: SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: () {
                    context.push('/movie/${widget.movie.id}/tickets/seats');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Select Seats',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
