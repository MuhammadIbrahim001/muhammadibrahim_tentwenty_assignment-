import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class MainWrapper extends StatefulWidget {
  final Widget child;

  const MainWrapper({required this.child, super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      switch (index) {
        case 0:
          context.go('/dashboard');
          break;
        case 1:
          context.go('/watch');
          break;
        case 2:
          context.go('/media_library');
          break;
        case 3:
          context.go('/more');
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: widget.child,
      bottomNavigationBar: Container(
        // increased height to accommodate safe area and avoid overlap
        // Using padding + intrinsic height by removing fixed height might be safer,
        // but to match design with curve, we need a container.
        // Let's use a safe area wrapper inside or just increase height to include bottom padding.
        // Or better: Let BottomNavigationBar handle its own sizing and wrap it in a decorated container that respects safe area.
        decoration: BoxDecoration(
          color: AppColors.bottomNavBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(27.r),
            topRight: Radius.circular(27.r),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(27.r),
            topRight: Radius.circular(27.r),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            backgroundColor: AppColors.bottomNavBackground,
            selectedItemColor: AppColors.white,
            unselectedItemColor: AppColors.grey,
            type: BottomNavigationBarType.fixed,
            showUnselectedLabels: true,
            selectedLabelStyle: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.normal,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.normal,
            ),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard),
                label: AppStrings.dashboard,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.play_circle_fill),
                label: AppStrings.watch,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.perm_media),
                label: AppStrings.mediaLibrary,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list),
                label: AppStrings.more,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
