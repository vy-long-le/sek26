# Chạy trong thư mục repo, sau khi đã `gh auth login`. An toàn khi chạy lại (--force cập nhật nhãn có sẵn).
$labels = @(
  @{ n = 'feature';             c = '1d76db'; d = 'Chức năng mới' },
  @{ n = 'bug';                 c = 'd73a4a'; d = 'Lỗi cần sửa' },
  @{ n = 'enhancement';         c = 'a2eeef'; d = 'Cải tiến tính năng' },
  @{ n = 'documentation';       c = '0075ca'; d = 'Tài liệu' },
  @{ n = 'chore';               c = 'ededed'; d = 'Dọn dẹp, cấu hình' },
  @{ n = 'ci';                  c = 'fbca04'; d = 'Thay đổi .github hoặc CI' },
  @{ n = 'tests';               c = 'c5def5'; d = 'Kiểm thử' },
  @{ n = 'priority/high';       c = 'b60205'; d = 'Ưu tiên cao' },
  @{ n = 'priority/low';        c = '0e8a16'; d = 'Ưu tiên thấp' },
  @{ n = 'status/needs-triage'; c = 'fef2c0'; d = 'Chờ phân loại' }
)
foreach ($l in $labels) {
  gh label create $l.n --color $l.c --description $l.d --force
}
