# 芝浦生のミカタ — ネイティブ土台（初回 TestFlight 用）

2026-12-24、MIKATA flight checklist に沿って生成コマンド（npm / Capacitor
CLI）から新規構築した。他大学のファイルを土台にコピーしたものではなく、
生成→値監査（audit_native_vs_sophia.py）で上智の確定値に合わせた土台。
2026-12-24 GoogleService-Info.plist 組み込み後に再監査し、hard な
食い違いはゼロ（「OK: 上智の確定値と一致」）になった。

## 確定値
- Bundle ID: `com.shibaura.mikata` / アプリ名: 芝浦生のミカタ / バージョン 1.0
- Team: 58RP7QNSTN（HYUTA MIWA）
- プロビジョニングプロファイル名（想定）: `Shibaura Mikata App Store`
  （ポータルでこの名前で作ること。違う名前で作ったら pbxproj と
  .github/workflows/ios-release.yml の PROFILE_NAME をその名前に直す）
- Firebase: 上智と共有プロジェクト `yotuya-b7aa2`（Web と同じ）
- テーマカラー / スプラッシュ背景 / WebView 背景: #008482（芝浦の Web
  theme-color・スプラッシュ地色）
- skipNativeAuth: true、CapacitorHttp は無効のまま（有効化はログイン破壊）
- launchShowDuration は未設定（0 にするとスプラッシュ保持が無効化される）
- アプリ内アップデート通知は未搭載（Web 側に実装が無いため。明治の初回
  ネイティブも同じ状態で出荷済み。入れる場合は Web 側実装が先）

## 同梱 Web について
- 2026-12-24 の科目詳細フォールバック修正済み（index MD5
  a3dc6e25e1988b30951ecc57a2e5dca5、sw v11、本番・プレビュー反映済み）。
  courses-rich-5/6.js と plan-meta.js は存在しない（404）が、詳細シートは
  基本情報で開くようになった（データの捏造はしていない）。
- シラバス本文データは未収集（リンクのみ）のまま。収集は康裕の判断待ち。

## ログイン監査（2026-12-24 実測・机上）
- 共有プロジェクトの Browser API キーに Identity Toolkit プローブを実施：
  capacitor://localhost / https://localhost / http://localhost はすべて
  受理（400 INVALID_ID_TOKEN＝リファラ制限を通過）。ネイティブ側の前提は
  揃っている。
- 一方、Web 本番ドメイン shibaura-no-mikata.sophianlife.workers.dev は
  同じキーで 403（リファラ未許可）。Web ログインがキー制限で弾かれる
  状態なので、Google Cloud コンソールで当該キーの HTTP リファラ許可
  リストにこのドメインの追加が必要（所有者作業）。Firebase Auth の
  承認ドメインへの追加も合わせて確認すること。
- Google / Apple プロバイダ自体は共有プロジェクト yotuya-b7aa2 側の
  設定（上智で使用中）に依存する。
- 実機でのログイン確認はまだ無い。ビルドが上がったら必ず実機で
  Google・Apple 両方を確認すること（ログイン never-break ルール）。

## 残っている前提（康裕／チーム側の作業）
1. GitHub リポジトリは作成済み： https://github.com/yasuhiro0602/SHIBAURA.git
   （このフォルダ一式がルートになる）
2. 【完了 2026-12-24】Firebase コンソール（プロジェクト yotuya-b7aa2）で
   iOS アプリを登録（Bundle ID: com.shibaura.mikata）し、本物の
   GoogleService-Info.plist を `native/ios/App/App/` に配置済み。
   plist の REVERSED_CLIENT_ID
   （com.googleusercontent.apps.876585514925-c6hr1sp6coc9ou5vk4tt8aeppbci36aa）
   も Info.plist の CFBundleURLTypes へ追加済み。
3. Apple Developer ポータルで App ID（com.shibaura.mikata、Sign in with
   Apple 有効）と App Store プロビジョニングプロファイル
   （名前: Shibaura Mikata App Store）を作成する。
4. App Store Connect でアプリを作成（名前は短く「芝浦生のミカタ」）。
5. リポジトリ Secrets の登録（他大学と同じ7点）:
   BUILD_CERTIFICATE_BASE64 / P12_PASSWORD / BUILD_PROVISION_PROFILE_BASE64 /
   KEYCHAIN_PASSWORD / ASC_KEY_ID / ASC_ISSUER_ID / ASC_API_KEY_BASE64

## ビルド
GitHub Actions の「iOS release (signed IPA)」を手動実行（workflow_dispatch）。
ビルド番号は実行番号がそのまま入る。Re-run は旧ファイルを使うので、
修正後は必ず新規 Run を使うこと。
