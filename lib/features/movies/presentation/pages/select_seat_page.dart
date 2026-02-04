import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/movie.dart';

// Seat Status Enum
enum SeatStatus { available, booked, selected }

enum SeatType { regular, vip }

class Seat {
  final int row;
  final int col; // Distinct column index (1-based)
  final SeatType type;
  SeatStatus status;

  Seat({
    required this.row,
    required this.col,
    required this.type,
    this.status = SeatStatus.available,
  });

  double get price => type == SeatType.vip ? 150.0 : 50.0;
  String get label => '$col / $row row';
}

class SelectSeatPage extends StatefulWidget {
  final Movie movie;

  const SelectSeatPage({super.key, required this.movie});

  @override
  State<SelectSeatPage> createState() => _SelectSeatPageState();
}

class _SelectSeatPageState extends State<SelectSeatPage> {
  // Rows x Columns grid essentially
  late List<List<Seat?>> _seatLayout;
  final TransformationController _transformController =
      TransformationController();

  @override
  void initState() {
    super.initState();
    _generateLayout();
  }

  void _generateLayout() {
    _seatLayout = [];
    int totalRows = 10;

    for (int r = 1; r <= totalRows; r++) {
      List<Seat?> rowSeats = [];
      SeatType rowType = (r == totalRows) ? SeatType.vip : SeatType.regular;

      // Left Block: 2 seats (Col 1-2) or empty for first few rows if design requires
      // Image shows consistent left block
      for (int c = 1; c <= 2; c++) {
        rowSeats.add(_createSeat(r, c, rowType));
      }

      rowSeats.add(null); // Aisle Gap

      // Center Block: 8 seats max
      // Tapering logic for top rows
      int centerSeatsCount = 8;
      if (r == 1) centerSeatsCount = 6;
      if (r == 2) centerSeatsCount = 7;

      int sidePadding = (8 - centerSeatsCount) ~/ 2;
      // Add visual null-padding for centering the tapering rows
      for (int k = 0; k < sidePadding; k++) {
        rowSeats.add(null); // visual spacer
      }

      for (int c = 1; c <= centerSeatsCount; c++) {
        // Col numbering continues from left block (2) -> 3..10
        // Actually, let's keep consistent layout numbering 1..12
        // Left (1,2), Center (3..10), Right (11,12)
        int realColIndex = 2 + c;
        rowSeats.add(_createSeat(r, realColIndex, rowType));
      }

      // Right block padding compensation
      // If row has 6 seats (pads=1), we added 1 null. Total so far: 2 + 1 + 1 + 6 = 10 items.
      // We need 2 gap + 8 center + gap = 11 items equivalent width for center block area
      for (int k = 0; k < sidePadding; k++) {
        rowSeats.add(null);
      }
      // If odd taper (7 seats), padding is integer division 0. Fix:
      if (centerSeatsCount == 7) {
        // 8-7 = 1. We added 0 padding left. Add 1 padding right to center it loosely or align?
        // Let's just add one spacer at the end of center block
        rowSeats.add(null);
      }

      rowSeats.add(null); // Aisle Gap

      // Right Block: 2 seats (Col 11-12)
      for (int c = 1; c <= 2; c++) {
        // approximate col index
        rowSeats.add(_createSeat(r, 10 + c, rowType));
      }

      _seatLayout.add(rowSeats);
    }
  }

  Seat _createSeat(int r, int c, SeatType type) {
    // Mock booking logic
    bool isBooked = (r * c * 7) % 19 == 0 || (r == 10 && c == 5);
    return Seat(
      row: r,
      col: c,
      type: type,
      status: isBooked ? SeatStatus.booked : SeatStatus.available,
    );
  }

  void _toggleSeat(Seat seat) {
    if (seat.status == SeatStatus.booked) return;
    setState(() {
      if (seat.status == SeatStatus.selected) {
        seat.status = SeatStatus.available;
      } else {
        seat.status = SeatStatus.selected;
      }
    });
  }

  double get _totalPrice {
    double total = 0;
    for (var row in _seatLayout) {
      for (var seat in row) {
        if (seat != null && seat.status == SeatStatus.selected) {
          total += seat.price;
        }
      }
    }
    return total;
  }

  Seat? get _lastSelectedSeat {
    // Just for the chip display example
    for (var row in _seatLayout) {
      for (var seat in row) {
        if (seat != null && seat.status == SeatStatus.selected) return seat;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColors.textBlack,
            size: 20.sp,
          ),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        title: Column(
          children: [
            Text(
              widget.movie.title,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'March 5, 2021 | 12:30 Hall 1',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.lightBlue,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Map Area
            Expanded(
              child: Stack(
                children: [
                  InteractiveViewer(
                    transformationController: _transformController,
                    minScale: 0.5,
                    maxScale: 3.0,
                    boundaryMargin: EdgeInsets.all(50.w),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 20.h,
                      ),
                      child: Column(
                        children: [
                          // Screen
                          CustomPaint(
                            size: Size(250.w, 30.h),
                            painter: ScreenPainter(),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            'SCREEN',
                            style: TextStyle(
                              fontSize: 8.sp,
                              color: Colors.grey.shade400,
                              letterSpacing: 1.5,
                            ),
                          ),
                          SizedBox(height: 20.h),

                          // Seat Grid
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Row Numbers Column
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(_seatLayout.length, (
                                  index,
                                ) {
                                  return Container(
                                    height: 8.w,
                                    margin: EdgeInsets.only(bottom: 6.h),
                                    alignment: Alignment.centerRight,
                                    width: 15.w,
                                    child: Text(
                                      '${index + 1}',
                                      style: TextStyle(
                                        fontSize: 8.sp,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textBlack,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              SizedBox(width: 8.w),
                              // Seats Column
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(_seatLayout.length, (
                                  rowIndex,
                                ) {
                                  final rowItems = _seatLayout[rowIndex];
                                  return Container(
                                    height: 8.w,
                                    margin: EdgeInsets.only(bottom: 6.h),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: rowItems.map((seat) {
                                        if (seat == null) {
                                          return SizedBox(
                                            width: 8.w,
                                          ); // Aisle width - reduced to match seat size
                                        }
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 1.w,
                                          ),
                                          child: GestureDetector(
                                            onTap: () => _toggleSeat(seat),
                                            child: _SeatWidget(seat: seat),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Zoom Controls (Bottom Right of Map Area)
                  Positioned(
                    right: 20.w,
                    bottom: 20.h,
                    child: Row(
                      children: [
                        _ZoomButton(
                          icon: Icons.add,
                          onTap: () {
                            final Matrix4 matrix = _transformController.value
                                .clone();
                            matrix.scale(1.2);
                            _transformController.value = matrix;
                          },
                        ),
                        SizedBox(width: 10.w),
                        _ZoomButton(
                          icon: Icons.remove,
                          onTap: () {
                            final Matrix4 matrix = _transformController.value
                                .clone();
                            matrix.scale(0.8);
                            _transformController.value = matrix;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Divider Line
            Container(height: 1.h, color: Colors.grey.shade300, width: 330.w),
            SizedBox(height: 15.h),

            // Legend
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _LegendItem(
                        color: const Color(0xFFCD9D0F),
                        label: 'Selected',
                      ),
                      _LegendItem(
                        color: const Color(0xFFDBDBDF),
                        label: 'Not available',
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _LegendItem(
                        color: const Color(0xFF564CA3),
                        label: 'VIP (150\$)',
                      ),
                      _LegendItem(
                        color: AppColors.lightBlue,
                        label: 'Regular (50\$)',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.h),

            // Use Spacer to push selected chip & checkout to bottom if needed,
            // but usually we want it fixed height.

            // Selected Chips Line (Example)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: _lastSelectedSeat != null
                    ? Container(
                        margin: EdgeInsets.symmetric(vertical: 5.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _lastSelectedSeat!.label,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textBlack,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap: () {
                                _toggleSeat(_lastSelectedSeat!);
                              },
                              child: Icon(
                                Icons.close,
                                size: 16.sp,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                      )
                    : SizedBox(height: 36.h), // Placeholder height
              ),
            ),

            SizedBox(height: 5.h),

            // Bottom Payment Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    offset: const Offset(0, -4),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Price',
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: AppColors.grey,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          '\$ ${_totalPrice.toInt()}',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textBlack,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: SizedBox(
                      height: 50.h,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.lightBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Proceed to pay',
                          style: TextStyle(
                            color: Colors.white,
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
          ],
        ),
      ),
    );
  }
}

class _SeatWidget extends StatelessWidget {
  final Seat seat;

  const _SeatWidget({required this.seat});

  @override
  Widget build(BuildContext context) {
    Color color;
    if (seat.status == SeatStatus.selected) {
      color = const Color(0xFFCD9D0F);
    } else if (seat.status == SeatStatus.booked) {
      color = const Color(0xFFDBDBDF);
    } else if (seat.type == SeatType.vip) {
      color = const Color(0xFF564CA3);
    } else {
      color = AppColors.lightBlue;
    }

    // Creating the specific "Armchair" shape
    // A rounded square with small armrests or just a nice rounded shape
    return Container(
      width: 8.w, // SIGNIFICANTLY SMALLER
      height: 8.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(2.r),
          topRight: Radius.circular(2.r),
          bottomLeft: Radius.circular(2.r),
          bottomRight: Radius.circular(2.r),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.chair_rounded, color: color, size: 16.sp),
        SizedBox(width: 8.w),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _ZoomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ZoomButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32.w,
        height: 32.w,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.grey, size: 20.sp),
      ),
    );
  }
}

class ScreenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.lightBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final path = Path();
    // Subtle curve
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, 0, size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
