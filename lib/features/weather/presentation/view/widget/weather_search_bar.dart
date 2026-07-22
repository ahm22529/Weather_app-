import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherSearchBar extends StatefulWidget {
  const WeatherSearchBar({
    super.key,
    required this.onSearch,
    required this.isLoading,
    required this.mood,
    this.onQueryChanged,
    this.initialCity,
    this.compact = true,
  });

  final ValueChanged<String> onSearch;
  final ValueChanged<String>? onQueryChanged;
  final bool isLoading;
  final WeatherMood mood;
  final String? initialCity;
  final bool compact;

  @override
  State<WeatherSearchBar> createState() => _WeatherSearchBarState();
}

class _WeatherSearchBarState extends State<WeatherSearchBar> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialCity ?? '');
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    widget.onSearch(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: 16.w),
          Icon(Icons.search_rounded, color: widget.mood.muted, size: 22.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _submit(),
              onChanged: (value) {
                setState(() {});
                widget.onQueryChanged?.call(value);
              },
              style: TextStyle(
                color: widget.mood.onSurface,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
              cursorColor: widget.mood.accent,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Search any city',
                hintStyle: TextStyle(
                  color: widget.mood.muted.withValues(alpha: 0.75),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          if (_controller.text.isNotEmpty)
            IconButton(
              onPressed: () {
                _controller.clear();
                widget.onQueryChanged?.call('');
                setState(() {});
              },
              icon: Icon(
                Icons.close_rounded,
                color: widget.mood.muted,
                size: 18.sp,
              ),
            ),
          Padding(
            padding: EdgeInsets.only(right: 6.w),
            child: Material(
              color: widget.mood.accent,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: widget.isLoading ? null : _submit,
                child: SizedBox(
                  width: 44.w,
                  height: 44.w,
                  child: Center(
                    child: widget.isLoading
                        ? SizedBox(
                            width: 18.w,
                            height: 18.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: _buttonForeground,
                            ),
                          )
                        : Icon(
                            Icons.arrow_forward_rounded,
                            color: _buttonForeground,
                            size: 22.sp,
                          ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color get _buttonForeground {
    final isLightAccent = widget.mood.type == WeatherMoodType.mist ||
        widget.mood.type == WeatherMoodType.snow ||
        widget.mood.type == WeatherMoodType.clear ||
        widget.mood.type == WeatherMoodType.hot;
    return isLightAccent ? const Color(0xFF1A1A1A) : Colors.white;
  }
}
