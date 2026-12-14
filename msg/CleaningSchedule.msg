# ロボットの地図に紐づく週次清掃予約。
string id                          # 予約識別子（1〜64文字）
bool enabled                       # 有効な予約だけ定刻判定する
uint8 hour                         # 開始時 [0..23]
uint8 minute                       # 開始分 [0..59]
uint8[] weekdays                   # ISO曜日 [1:月曜..7:日曜]
string timezone                    # IANAタイムゾーン
string map_revision                # 地図の内容を識別する値
geometry_msgs/PolygonStamped zone  # 清掃範囲 [m]
