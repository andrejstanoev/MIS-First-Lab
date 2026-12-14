String _twoDigits(int n) => n.toString().padLeft(2, '0');

String formatDate(DateTime d) =>
    '${_twoDigits(d.day)}.${_twoDigits(d.month)}.${d.year}';

String formatTime(DateTime d) =>
    '${_twoDigits(d.hour)}:${_twoDigits(d.minute)}';

String formatTimeRemaining(DateTime target, {DateTime? now}) {
  final diff = target.difference(now ?? DateTime.now());
  if (diff.isNegative) return 'Испитот е веќе одржан';
  final days = diff.inDays;
  final hours = diff.inHours % 24;
  return '$days дена, $hours часа';
}
