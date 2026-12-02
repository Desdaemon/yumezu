# Japanese UI strings. Most world names already come in Japanese from the wiki: see
# `World::title_jp`.
#
# Missing messages fall back to `en-US`. Message IDs and variables must match `en-US`.

language-name = 日本語
language = 言語

system-theme = システムテーマ
system-theme-painted = 標準

## Loading screen.

dump-loading = 読み込み中...
dump-failed = 世界のデータを読み込めませんでした。
webgl-refused = ブラウザがこのページの3D表示を止めています。ブラウザを完全に終了して開き直し、再読み込みしてください。

# 世界のデータを組み立てているサーバーが、いま何をしているか。`world::building` を参照。
dump-task-changes = wikiの更新を確認しています…
dump-task-worlds = 世界を読み込んでいます…
dump-task-connections = 世界のつながりを読み込んでいます…
dump-task-assembling = グラフを組み立てています…

## The browse window and its tabs.

tab-worlds = マップ
tab-authors = ツクラー
tab-versions = バージョン

## The graph tab.

fps = { $fps } fps
graph-size = { $worlds } マップ、{ $connections } 接続
arrangement = 配置
arrangement-flat = 平面
arrangement-radial = 放射
arrangement-free = 自由
arrangement-tree = 樹形
arrangement-orbital = 天球
search-worlds = マップを検索 (英名で検索可能)
search-authors = ツクラーを検索
search-versions = バージョンを検索

worlds = { $count } マップ

showing-authors = { $total } 名
showing-authors-cut = { $total } 名中 { $shown } 名
showing-versions = { $total } 件のバージョン
showing-versions-cut = { $total } 件中 { $shown } 件のバージョン

world-author = ツクラー
world-author-hint = ツクラーのマップをすべて表示
world-english-name = 英名
world-english-wiki = 海外wikiで見る
world-map-hint = 地図を見る
world-move-up = 真上のマップを表示
world-connections = 接続 { $count }本、
world-descendants = 後続 { $count }マップ
dead-end = 行き止まり
junction = 分岐点

nothing-selected = マップをクリックすると原点までの経路をたどります。右クリックで詳細を表示します。

untaken-worlds = ヒントを見る
untaken-worlds-hint = まだ訪れていない場所につながるマップを、もう一度訪れてみましょう。

## The route to the origin world.

route-length = 原点から { $count } 接続
path-length = { $origin } から { $count } 接続
no-path = ここへの道はありません。
way-length = { $count } 接続
directions-title = { $origin } → { $destination }
way-via = { $world } 経由
zoom-in-world = マップを中心に
zoom-out-route = 経路全体を表示
trace-route = このマップへの経路をたどる

## Forward connections of a world.

no-forward-connections = 降下接続はありません。
forward-connections = 降下接続 { $count }本

## Descendants of a world.

no-notable-descendants = 主要な後続マップはありません。
notable-descendants = 主要な後続マップ:
notable-world = { $title } ({ $kind }、接続 { $degree })

## The catalogs.

author-row = { $name } ({ $worlds })
version-row = { $name } ({ $worlds })
version-row-dated = { $name } ({ $worlds }, { $released })
version-released = { $released } 実装
version-added = { $worlds } 追加
layer-depth = 深さ { $depth }

## Context menu (right click).

menu-descendants = 後続マップを強調
menu-directions-to = ここへの経路
menu-directions-to-hint = { $world } からここまでの経路を表示
menu-directions-from = ここからの経路
menu-directions-from-hint = ここから { $world } までの経路を表示
menu-open-wiki = wikiで見る

## The depth stepper ("rocker") in the corner.

rocker-shallower = 浅く
rocker-deeper = 深く
reset-camera = 視点をリセット

## The settings tab.

hub-push = ハブの反発
hub-push-hint = 値が大きいほど、接続の多いマップが周囲から遠ざかります
link-reach = 接続の長さ
link-reach-hint = つながった2つのマップが離れられる距離を階層数で表します。配置ごとに別々に保存されます。一方通行の接続はさらに長く伸びます
pull-across-branches = 枝をまたいで引き寄せる
restart-layout = 配置をやり直す
restart-layout-hint = マップを散らばらせて、もう一度落ち着くまで動かします
pull-across-branches-hint = 放射と天球の配置で、ネクサスの別々の扉から行けるマップ同士の接続も互いを引き寄せます
ui-scale = UIの大きさ
antialias = 画像の輪郭をなめらかに
antialias-hint = ワールドの画像の輪郭をなめらかにします。線は常になめらかです。
    スマートフォンやタブレットではフレームレートが下がります。
antialias-restart = 次回の起動から反映されます。

leaning = 指したマップへ寄る
leaning-hint = 一覧でマップを指すと、視点がゆっくりとそこへ寄ります。オフにすると視点は動きません。
show-controls = 操作方法を表示
clear-cache = ダウンロードを消去
clear-cache-hint = 起動をまたいで保存したマップの画像を消去します。次に見るときは取得し直します
clear-cache-clearing = 消去中...
clear-cache-done = ダウンロードを消去しました
clear-cache-failed = ダウンロードを消去できませんでした
app-update-check = 更新を確認
app-update-check-hint = このビルドより新しいリリースがあるかGitHubに問い合わせます
app-update-checking = 確認中...
app-update-current = これが最新のリリースです
app-update-ready = { $version } が利用できます
app-update-install = インストール
app-update-installing = ダウンロード中...
app-update-installed = インストールしました。次回の起動から反映されます。
app-update-failed = 更新を取得できませんでした
stamp = { $year }/{ $month }/{ $day } { $hour }:{ $minute }

last-update = データ更新: { $when }
last-update-hint = データをwikiから読み取った日時
last-full-update = 全体の再取得: { $when }
last-full-update-hint = 全体の再取得では、wikiから最新のデータを読み直し、名前が変わったマップが残した空きを詰めます。

## YNOproject にログインして、行ったことのある世界だけを描く。

yno = YNOprojectでの探検記録
yno-loading = 記録を読み込み中...
yno-hint = YNOprojectにログインすると、探検記録をこのグラフに表示できます。
yno-user = ユーザー名
yno-password = パスワード
yno-sign-in = ログイン
yno-sign-out = ログアウト
yno-working = ログイン中...
yno-signed-out = セッションの有効期限が切れました。もう一度ログインしてください。
yno-signed-in = ログインしました。
yno-completion = { $seen } / { $worlds }（{ $percent }%）
yno-completion-hint = 発見したマップの割合です。
yno-refresh = 更新
yno-refresh-hint = 訪問済みのマップをYNOprojectから再度読み込みます。
yno-promise = ユーザー名とパスワードは、YNOprojectでの探検記録を読み取るためだけに使います。yumezuがそれらを他人に共有することも、アカウントを変更することもありません。
yno-source = アカウントの扱いについて
menu-reveal = 【デバグ】訪問済みとみなす
menu-reveal-hint = 更新ボタンで新しいマップが増えた状態を再現します。
frontier = 探検者モード
frontier-hint = 訪問済みのマップだけを表示します。そこから1つ先のマップは未訪問の場所として表示します。
unvisited-location = 未訪問の場所
github-link = GitHubで見る
download-for = {$platform}版をダウンロード

## Controls guide, shown the first time the app opens.

guide-title = 操作方法
guide-inputs = 入力
guide-fly-action = 前後に移動
guide-strafe-action = 左右に移動
guide-orbit-mouse-input = 左クリック
guide-orbit-mouse-action = 視点回転
guide-orbit-touch-input = 指1本
guide-orbit-touch-action = 視点回転
guide-options-input = 右クリック
guide-options-action = メニュー
guide-pan-input = 右クリック（長押し）
guide-pan-action = 平行移動
guide-pinch-input = 指2本
guide-pinch-action = 拡大縮小・平行移動
guide-scroll-input = ホイール
guide-scroll-action = 拡大縮小
guide-rocker = 深さスイッチ
guide-rocker-body = 右下の2つの矢印は、グラフの層をまとめて選びます。
guide-got-it = わかった
dont-show-again = 今後は表示しない

## Web build: link to the native app for the visitor's platform.

download-app = {$platform}アプリを入手

## The wiki's maps.

map-none = 海外wikiにはこのマップの地図が掲載されていません。
map-missing = 地図の画像を読み込めません。
map-fit = マップ全体をウィンドウに収める
map-maximize = ウィンドウを画面いっぱいに広げる
map-restore = ウィンドウを元の大きさに戻す

## Connection requirements.

gate-effect = エフェクトが必要
gate-chance = 確率あり
gate-seasonal = 季節限定
gate-locked = 反対側の入口から解除
gate-locked-condition = 条件付きで解除
gate-exit-point = ショートカットの出口から逆走
gate-dead-end = 反対側の孤立エリアからのみ
gate-isolated = 孤立エリアへ通じる

gate-effect-detail = { $effects } が必要
gate-chance-detail = 確率 { $chance }
gate-seasonal-detail = { $season ->
        [Spring] 春のみ
        [Summer] 夏のみ
        [Fall] 秋のみ
        [Winter] 冬のみ
       *[other] { $season } のみ
    }

## エフェクト: the game's names, in game order. Lists use the Japanese separator, not the
## wiki's comma.

effect-separator = 、
effect-bike = バイク
effect-boy = おとこのこ
effect-chainsaw = チェーンソー
effect-lantern = カンテラ
effect-fairy = ようせい
effect-spacesuit = うちゅうふく
effect-glasses = めがね
effect-rainbow = にじ
effect-wolf = おおかみ
effect-eyeball-bomb = めだまばくだん
effect-telephone = くろでんわ
effect-maiko = まいこ
effect-twintails = ツインテール
effect-penguin = ぺんぎん
effect-insect = むし
effect-spring = バネ
effect-invisible = とうめい
effect-gakuran = がくラン
effect-plaster-cast = ギプス
effect-stretch = せのび
effect-haniwa = はにわ
effect-trombone = トロンボーン
effect-cake = ケーキ
effect-child = こども
effect-red-riding-hood = あかずきん
effect-tissue = ティッシュ
effect-bat = コウモリ
effect-polygon = ポリゴン
effect-teru-teru-bozu = てるてるぼうず
effect-marginal = マージナル
effect-drum = ドラムかん
effect-grave = おはか
effect-crossing = ふみきり
effect-bunny-ears = うさみみ
effect-dice = サイコロ

## Connection direction.

passage-freely = 自由に通行
passage-free-both = 両方通行です。
passage-one-way = 一方通行です。
passage-no-entry = ここからは入れません。
passage-none = 現在は通行できません。
passage-dead-end = メインエリアからは入れません。
passage-isolated = メインエリアにつながりません。
passage-locked-out = 反対側の入口から解除できます。
passage-locked-back = 反対側の入口からこの領域への通行を解除します。
passage-both =
    ここから: { $out }
    ここへ: { $back }。
passage-out-only = ここからのみ: { $out }
passage-back-only = ここへのみ: { $back }
