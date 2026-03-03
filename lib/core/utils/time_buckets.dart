class TimeBucket {
  final int hourIndex;
  final DateTime start;
  final DateTime end;

  const TimeBucket({
    required this.hourIndex,
    required this.start,
    required this.end,
  });
}

List<TimeBucket> buildHourlyBuckets(DateTime start, DateTime now) {
  if (now.isBefore(start)) now = start;
  final elapsedSeconds = now.difference(start).inSeconds;
  final hours = ((elapsedSeconds / 3600.0).ceil()).clamp(1, 9999);

  final out = <TimeBucket>[];
  for (int i = 0; i < hours; i++) {
    out.add(
      TimeBucket(
        hourIndex: i,
        start: start.add(Duration(hours: i)),
        end: start.add(Duration(hours: i + 1)),
      ),
    );
  }
  return out;
}