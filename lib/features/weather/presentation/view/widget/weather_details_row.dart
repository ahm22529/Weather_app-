import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/utils/app_styles.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherDetailsRow extends StatelessWidget {
  const WeatherDetailsRow({
    super.key,
    required this.weather,
    required this.mood,
    this.asGrid = true,
  });

  final WeatherModel weather;
  final WeatherMood mood;
  final bool asGrid;

  @override
  Widget build(BuildContext context) {
    final items = [
      _DetailItem(
        icon: Icons.thermostat_rounded,
        label: 'Feels',
        value: '${weather.feelsLikeC.round()}°',
      ),
      _DetailItem(
        icon: Icons.water_drop_rounded,
        label: 'Humidity',
        value: '${weather.humidity}%',
      ),
      _DetailItem(
        icon: Icons.air_rounded,
        label: 'Wind',
        value: '${weather.windKph.round()}',
        unit: 'km/h',
      ),
      _DetailItem(
        icon: Icons.wb_sunny_rounded,
        label: 'UV',
        value: weather.uv.toStringAsFixed(0),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final useTwoColumns = constraints.maxWidth < 520 || asGrid;
        if (useTwoColumns) {
          return Column(
            children: [
              Row(
                children: [
                  Expanded(child: _DetailCard(item: items[0], mood: mood)),
                  SizedBox(width: 10.w),
                  Expanded(child: _DetailCard(item: items[1], mood: mood)),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(child: _DetailCard(item: items[2], mood: mood)),
                  SizedBox(width: 10.w),
                  Expanded(child: _DetailCard(item: items[3], mood: mood)),
                ],
              ),
            ],
          );
        }

        return Row(
          children: items
              .map(
                (e) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: e == items.last ? 0 : 10.w),
                    child: _DetailCard(item: e, mood: mood),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _DetailItem {
  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
    this.unit,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? unit;
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.item, required this.mood});

  final _DetailItem item;
  final WeatherMood mood;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              color: mood.accent.withValues(alpha: 0.22),
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: mood.accent, size: 18.sp),
          ),
          SizedBox(height: 12.h),
          Text(
            item.label,
            style: TextStyle(
              color: mood.muted,
              fontSize: getResponsiveFontSize(context, fontSize: 12),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2.h),
          RichText(
            text: TextSpan(
              text: item.value,
              style: TextStyle(
                color: mood.onSurface,
                fontWeight: FontWeight.w700,
                fontSize: getResponsiveFontSize(context, fontSize: 18),
              ),
              children: [
                if (item.unit != null)
                  TextSpan(
                    text: ' ${item.unit}',
                    style: TextStyle(
                      color: mood.muted,
                      fontWeight: FontWeight.w500,
                      fontSize: getResponsiveFontSize(context, fontSize: 11),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
