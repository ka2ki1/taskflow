# TaskFlow

チーム向けタスク管理アプリ（Laravel API + React SPA + Docker）

## 必要なもの
- Docker / Docker Compose
- make
- （Windows の場合）WSL2。リポジトリは WSL 側（`~/` 以下）に置く

## セットアップ
```bash
git clone git@github.com:ka2ki1/taskflow.git
cd taskflow
make init
```

| URL | 内容 |
|---|---|
| http://localhost:8080 | アプリ |
| http://localhost:8025 | Mailpit（送信メールの確認） |
| localhost:3307 | MySQL（user: taskflow / pass: secret） |

## よく使うコマンド
| コマンド | 内容 |
|---|---|
| `make up` / `make down` | 起動 / 停止 |
| `make ps` | 状態確認 |
| `make logs` | ログ表示 |
| `make migrate` | マイグレーション |
| `make fresh` | DB作り直し（全データ削除） |
| `make test` | テスト |
| `make shell` | app コンテナに入る |

## ドキュメント
- [要件定義](docs/requirements.md) / [ロードマップ](docs/roadmap.md)
- [アーキテクチャ](docs/architecture.md) / [DB設計](docs/database.md) / [API設計](docs/api.md)
- [Git運用ルール](docs/git-workflow.md)
