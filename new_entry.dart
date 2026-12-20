import 'dart:io';

void main() {
  final file = File('log.md');

  //1. 지금까지 쓴 일지 제목(#으로 시작하는 줄) 모으기
  final lines = file.readAsLinesSync();
  final titles = lines.where((line) => line.startsWith('#')).toList();

  // 2. 오늘 날씨를 12/20 모양으로 만들기
  final now = DateTime.now();
  final month = now.month.toString().padLeft(2,'0');
  final day = now.day.toString().padLeft(2,'0');
  final today = '$month/$day';

  // 3. 오늘 일지가 이미 있으면 멈추기
  if (titles.any((title) => title.startsWith('# $today'))) {
  print('Already exists" $today');
  return;
}

// 4. D+ 숫자 = 지금까지 쓴 일지 수 +1
final dayCount = titles.length + 1;

// 5. log.md 맨 끝에 새 제목 추가
file.writeAsStringSync('\n# $today (D+$dayCount)\n- \n', mode: FileMode.append);
print('Added: # $today (D+$dayCount)');
}
