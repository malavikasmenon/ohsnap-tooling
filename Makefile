PROJECT_DIR = /opt/ohsnap
REPO_URL = git@github.com:abhinavgkrishnan/ohsnap.git

setup_project:
	sudo mkdir -p $(PROJECT_DIR)
	cd $(PROJECT_DIR) && npm init -y

init_project:
	cd $(PROJECT_DIR) && \
	npm install @farcaster/shuttle@^0.9.2 \
	@farcaster/hub-nodejs@^0.15.2 \
	commander@11.0.0 dotenv@16.4.5 \
	ioredis@^5.3.2 kysely@^0.26.1 neverthrow@^6.0.0 \
	pg@^8.12.0 pino@^8.12.1 pino-pretty@^10.0.0 \
	bullmq@^5.7.1 && \
	npm install --save-dev \
	@types/pg@^8.10.3 @types/node@^20.11.30 \
	tsx@^4.0.0 typescript@^5.0.0

fresh_code:
	cd $(PROJECT_DIR)
	git fetch
	git checkout master && git pull origin master

install_deps:
	cd $(PROJECT_DIR) && npm install

clean:
	cd $(PROJECT_DIR) && sudo rm -rf node_modules package-lock.json

start:
	cd $(PROJECT_DIR) && npm install && npm run start
