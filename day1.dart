String moodMessage(int score) {
  if (score >= 5) {
    return '오늘 기분 좋음';
  } else {
    return '오늘 기분 별로';
  }
}

void main() {
  var emotions = ['기쁨', '슬픔', '화남', '당황'];

  print(moodMessage(7));
  print(moodMessage(3));

  emotions.where((e) => e.contains('기')).forEach(print);
}