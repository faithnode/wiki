export PORT=80
export TAG=1.0.0

dev: ## Запускает сервер разработки
	docker run \
		--rm \
		--name wiki-front \
		-p ${PORT}:80 \
		--env WIKI_PROVIDER=local \
		--env WIKI_PROVIDER_LOCAL_PATH=/opt/wiki \
		--env CACHE_LIFETIME=1000 \
		--env APP_NAME=FaithNode \
		--env NAV_TITLE=FaithNode \
		-v "$(PWD)":/opt/wiki registry.gitlab.com/faithnode/faithnode/wiki-front:${TAG}
.PHONY: dev