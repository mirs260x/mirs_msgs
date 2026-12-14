# mirs platform ROS 2 Interfaces

mirsで使用するROS 2メッセージ・サービス定義。

| 定義 | 種別 | 用途 |
|---|---|---|
| `msg/BasicParam` | msg | 車体・PIDパラメータ（`/params`） |
| `srv/BasicCommand` | srv | 4パラメータ汎用コマンド（`/esp_cmd`） |
| `srv/ParameterUpdate` | srv | `BasicParam` と同形のパラメータ更新 |
| `srv/SimpleCommand` | srv | 空リクエストの単純コマンド（`/reboot`, `/reset_encoder`） |
| `msg/CleaningSchedule` | msg | 予約ID・有効状態・週次の開始時刻・曜日・タイムゾーン・地図識別子・清掃範囲。予約操作サービスの本文 |
| `srv/ManageCleaningSchedule` | srv | PCとBLE受信ノードから `cleaning_scheduler` へ最大32件の一覧取得・更新番号を照合した登録・削除を要求 |
| `srv/StartScheduledCleaning` | srv | `cleaning_scheduler` から `coverage_bridge` へ期限付きの走行受付を要求 |
