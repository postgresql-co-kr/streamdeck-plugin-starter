# Stream Deck Plugin Starter

[English](#english) | [한국어](#한국어) | [日本語](#日本語)

---

## English

A pnpm monorepo template for Stream Deck plugin development.

### 🚀 Getting Started

1. **Create your repository from template**
   - Go to [this repository on GitHub](https://github.com/postgresql-co-kr/streamdeck-plugin-starter)
   - Click the green **"Use this template"** button → **"Create a new repository"**
   - Name your repository and create it

2. **Clone your new repository**
   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-NEW-REPO.git
   cd YOUR-NEW-REPO
   pnpm install
   ```

3. **Configure your plugin** - Run the setup script to customize your plugin:
   ```bash
   ./setup-plugin.sh
   ```

4. **Build & Run**
   ```bash
   pnpm build
   pnpm verify
   ```

### 📁 Key Files

| File | Description |
|------|-------------|
| `packages/my-plugin/src/plugin.ts` | **Entry point** - Register your actions here |
| `packages/my-plugin/src/actions/` | **Actions folder** - Implement your button logic here |
| `packages/my-plugin/com.*.sdPlugin/manifest.json` | Plugin metadata (UUID, name, author, actions) |
| `packages/my-plugin/com.*.sdPlugin/ui/` | Property Inspector HTML |
| `packages/my-plugin/com.*.sdPlugin/imgs/` | Icons (plugin, category, action) |
| `packages/shared/src/` | Shared types and utilities |

### 💡 Development Tips

1. **Where to code**: Add your action logic in `packages/my-plugin/src/actions/`
2. **Register actions**: Import and register new actions in `plugin.ts`:
   ```typescript
   import { MyAction } from "./actions/my-action";
   streamDeck.actions.registerAction(new MyAction());
   ```
3. **Update manifest**: Add action metadata to `manifest.json` Actions array
4. **Watch mode**: Use `pnpm watch` for hot-reload during development
5. **Logs**: Check `~/Library/Logs/ElgatoStreamDeck/` (macOS) for debug logs

### 📋 Prerequisites

- **Node.js** 20.1.0+
- **pnpm** 8+
- **Stream Deck** app 6.9+

### 🔧 Available Scripts

| Script | Description |
|--------|-------------|
| `pnpm build` | Build the plugin |
| `pnpm watch` | Watch mode with auto-restart |
| `pnpm verify` | Enable dev mode, build, link, and restart |
| `pnpm validate` | Validate manifest against SDK schema |
| `pnpm release` | Build and package `.streamDeckPlugin` |

### 🔗 Resources

- [Stream Deck SDK Documentation](https://docs.elgato.com/streamdeck/sdk)
- [SDK Samples](https://github.com/elgatosf/streamdeck-plugin-samples)
- [@elgato/streamdeck npm](https://www.npmjs.com/package/@elgato/streamdeck)

---

## 한국어

Stream Deck 플러그인 개발을 위한 pnpm 모노레포 템플릿입니다.

### 🚀 시작하기

1. **템플릿으로 저장소 생성**
   - [이 GitHub 저장소](https://github.com/postgresql-co-kr/streamdeck-plugin-starter)로 이동
   - 초록색 **"Use this template"** 버튼 → **"Create a new repository"** 클릭
   - 저장소 이름을 지정하고 생성

2. **생성한 저장소 클론**
   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-NEW-REPO.git
   cd YOUR-NEW-REPO
   pnpm install
   ```

3. **플러그인 설정** - 설정 스크립트를 실행하여 플러그인을 커스터마이징하세요:
   ```bash
   ./setup-plugin.sh
   ```

4. **빌드 & 실행**
   ```bash
   pnpm build
   pnpm verify
   ```

### 📁 주요 파일

| 파일 | 설명 |
|------|------|
| `packages/my-plugin/src/plugin.ts` | **진입점** - 액션을 등록하는 파일 |
| `packages/my-plugin/src/actions/` | **액션 폴더** - 버튼 로직을 구현하는 곳 |
| `packages/my-plugin/com.*.sdPlugin/manifest.json` | 플러그인 메타데이터 (UUID, 이름, 작성자, 액션) |
| `packages/my-plugin/com.*.sdPlugin/ui/` | Property Inspector HTML |
| `packages/my-plugin/com.*.sdPlugin/imgs/` | 아이콘 (플러그인, 카테고리, 액션) |
| `packages/shared/src/` | 공유 타입 및 유틸리티 |

### 💡 개발 팁

1. **코딩 위치**: `packages/my-plugin/src/actions/`에 액션 로직 추가
2. **액션 등록**: `plugin.ts`에서 새 액션을 import하고 등록:
   ```typescript
   import { MyAction } from "./actions/my-action";
   streamDeck.actions.registerAction(new MyAction());
   ```
3. **manifest 업데이트**: `manifest.json`의 Actions 배열에 액션 메타데이터 추가
4. **Watch 모드**: 개발 중 hot-reload를 위해 `pnpm watch` 사용
5. **로그 확인**: `~/Library/Logs/ElgatoStreamDeck/` (macOS)에서 디버그 로그 확인

### 📋 필수 조건

- **Node.js** 20.1.0+
- **pnpm** 8+
- **Stream Deck** 앱 6.9+

### 🔧 사용 가능한 스크립트

| 스크립트 | 설명 |
|----------|------|
| `pnpm build` | 플러그인 빌드 |
| `pnpm watch` | 자동 재시작과 함께 watch 모드 |
| `pnpm verify` | 개발자 모드 활성화, 빌드, 링크, 재시작 |
| `pnpm validate` | SDK 스키마에 대해 manifest 검증 |
| `pnpm release` | `.streamDeckPlugin` 빌드 및 패키징 |

---

## 日本語

Stream Deckプラグイン開発のためのpnpmモノレポテンプレートです。

### 🚀 はじめに

1. **テンプレートからリポジトリを作成**
   - [このGitHubリポジトリ](https://github.com/postgresql-co-kr/streamdeck-plugin-starter)にアクセス
   - 緑色の **「Use this template」** ボタン → **「Create a new repository」** をクリック
   - リポジトリ名を指定して作成

2. **作成したリポジトリをクローン**
   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-NEW-REPO.git
   cd YOUR-NEW-REPO
   pnpm install
   ```

3. **プラグインの設定** - セットアップスクリプトを実行してプラグインをカスタマイズ：
   ```bash
   ./setup-plugin.sh
   ```

4. **ビルド＆実行**
   ```bash
   pnpm build
   pnpm verify
   ```

### 📁 主要ファイル

| ファイル | 説明 |
|----------|------|
| `packages/my-plugin/src/plugin.ts` | **エントリーポイント** - アクションを登録するファイル |
| `packages/my-plugin/src/actions/` | **アクションフォルダ** - ボタンロジックを実装する場所 |
| `packages/my-plugin/com.*.sdPlugin/manifest.json` | プラグインメタデータ（UUID、名前、作者、アクション） |
| `packages/my-plugin/com.*.sdPlugin/ui/` | Property Inspector HTML |
| `packages/my-plugin/com.*.sdPlugin/imgs/` | アイコン（プラグイン、カテゴリ、アクション） |
| `packages/shared/src/` | 共有タイプとユーティリティ |

### 💡 開発のヒント

1. **コードの場所**: `packages/my-plugin/src/actions/`にアクションロジックを追加
2. **アクション登録**: `plugin.ts`で新しいアクションをインポートして登録：
   ```typescript
   import { MyAction } from "./actions/my-action";
   streamDeck.actions.registerAction(new MyAction());
   ```
3. **manifest更新**: `manifest.json`のActionsarray にアクションメタデータを追加
4. **Watchモード**: 開発中のホットリロードには`pnpm watch`を使用
5. **ログ確認**: `~/Library/Logs/ElgatoStreamDeck/`（macOS）でデバッグログを確認

### 📋 必要条件

- **Node.js** 20.1.0+
- **pnpm** 8+
- **Stream Deck**アプリ 6.9+

### 🔧 利用可能なスクリプト

| スクリプト | 説明 |
|------------|------|
| `pnpm build` | プラグインをビルド |
| `pnpm watch` | 自動再起動付きのwatchモード |
| `pnpm verify` | 開発モード有効化、ビルド、リンク、再起動 |
| `pnpm validate` | SDKスキーマに対してmanifestを検証 |
| `pnpm release` | `.streamDeckPlugin`のビルドとパッケージング |

---

## License

MIT
