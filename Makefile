# レシピの先頭をタブではなく ">" にする（コピペでタブが崩れる事故を防ぐ）
.RECIPEPREFIX = >
.PHONY: init up down build restart ps logs shell migrate fresh tinker test

init: ## 初回セットアップ（clone した直後に1回だけ）
> @[ -f backend/.env ] || cp backend/.env.example backend/.env
> docker compose up -d --build
> docker compose exec app composer install
> @grep -q '^APP_KEY=base64' backend/.env || docker compose exec app php artisan key:generate
> docker compose exec app php artisan migrate
> @echo "→ http://localhost:8080"

up: ## 起動
> docker compose up -d

down: ## 停止
> docker compose down

build: ## イメージを作り直す
> docker compose build --no-cache

restart: down up

ps: ## 状態確認
> docker compose ps

logs: ## ログを見る（Ctrl+C で終了）
> docker compose logs -f --tail=100

shell: ## appコンテナに入る
> docker compose exec app sh

migrate: ## テーブル作成
> docker compose exec app php artisan migrate

fresh: ## DBを作り直す（全データ削除）
> docker compose exec app php artisan migrate:fresh --seed

tinker: ## Laravelの対話シェル
> docker compose exec app php artisan tinker

test: ## テスト実行
> docker compose exec app php artisan test
