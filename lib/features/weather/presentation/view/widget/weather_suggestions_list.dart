import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/weather/data/models/city_suggestion.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherSuggestionsList extends StatelessWidget {
  const WeatherSuggestionsList({
    super.key,
    required this.suggestions,
    required this.mood,
    required this.onSelect,
    this.isLoading = false,
    this.errorMessage,
  });

  final List<CitySuggestion> suggestions;
  final WeatherMood mood;
  final ValueChanged<CitySuggestion> onSelect;
  final bool isLoading;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final hasError = errorMessage != null && errorMessage!.isNotEmpty;
    if (!isLoading && suggestions.isEmpty && !hasError) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 10.h),
      constraints: BoxConstraints(maxHeight: 240.h),
      decoration: BoxDecoration(
        color: const Color(0xE6121A24),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: isLoading
          ? Padding(
              padding: EdgeInsets.symmetric(vertical: 18.h),
              child: Center(
                child: SizedBox(
                  width: 22.w,
                  height: 22.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: mood.accent,
                  ),
                ),
              ),
            )
          : hasError
              ? Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 16.h,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: mood.accent,
                        size: 18.sp,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          errorMessage!,
                          style: TextStyle(
                            color: mood.muted,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  shrinkWrap: true,
                  itemCount: suggestions.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                  itemBuilder: (context, index) {
                    final item = suggestions[index];
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        Icons.location_on_rounded,
                        color: mood.accent,
                        size: 20.sp,
                      ),
                      title: Text(
                        item.name,
                        style: TextStyle(
                          color: mood.onSurface,
                          fontWeight: FontWeight.w700,
                          fontSize: 14.sp,
                        ),
                      ),
                      subtitle: Text(
                        '${item.region.isEmpty ? '' : '${item.region}, '}${item.country}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: mood.muted,
                          fontSize: 12.sp,
                        ),
                      ),
                      onTap: () => onSelect(item),
                    );
                  },
                ),
    );
  }
}
