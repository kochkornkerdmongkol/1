import 'package:flutter/material.dart';
import 'cal_event.dart';
import 'app_colors.dart';

class EventsBoard extends StatelessWidget {
  final int hoursStart; // 7 = 07 AM
  final int hoursEnd; // 17 = 05 PM
  final List<CalEvent> events;

  const EventsBoard({
    super.key,
    required this.hoursStart,
    required this.hoursEnd,
    required this.events,
  });

  static const double hourHeight = 60;
  static const double headerH = 70;

  @override
  Widget build(BuildContext context) {
    final totalHours = hoursEnd - hoursStart;
    return Container(
      height: headerH + hourHeight * totalHours,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          // ตารางเวลา
          Positioned.fill(
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      "INCOMING EVENTS",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        padding: const EdgeInsets.all(6),
                        child: const Icon(Icons.add, size: 20),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: totalHours,
                    itemBuilder: (_, i) {
                      final h24 = hoursStart + i;
                      return SizedBox(
                        height: hourHeight,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 52,
                              child: Text(
                                _label(h24),
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(child: _dotted()),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // การ์ด Event
          ...events.map((e) {
            final top = headerH + (e.startHour - hoursStart) * hourHeight;
            final height = (e.endHour - e.startHour) * hourHeight - 10;
            return Positioned(
              left: 70,
              right: 14,
              top: top,
              height: height < 46 ? 46 : height,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(blurRadius: 2, color: Colors.black12),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      e.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(e.place, textAlign: TextAlign.center),
                    const SizedBox(height: 2),
                    Text(
                      e.timeLabel,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  static String _label(int h24) {
    final am = h24 < 12 ? "AM" : "PM";
    final h12 = h24 == 0 ? 12 : (h24 > 12 ? h24 - 12 : h24);
    return "${h12.toString().padLeft(2, '0')} $am";
  }

  static Widget _dotted() {
    return LayoutBuilder(
      builder: (_, c) {
        final n = (c.maxWidth / 8).floor();
        return Row(
          children: List.generate(
            n,
            (i) => Container(
              width: 6,
              height: 1.4,
              margin: const EdgeInsets.only(right: 2),
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        );
      },
    );
  }
}
