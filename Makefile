.PHONY: up down up-mysql up-kafka up-minio down-mysql down-kafka down-minio

up: up-mysql up-kafka up-minio

down: down-mysql down-kafka down-minio

build-spark:
	docker-compose -f techstack/spark/docker-compose.yml build

up-all:
	make up-mysql
	make up-kafka
	make up-minio

up-mysql:
	docker-compose -f techstack/mysql/docker-compose.yml up -d

up-kafka:
	docker-compose -f techstack/kafka/compose/docker-compose.yml up -d

up-minio:
	docker-compose -f techstack/minIO/docker-compose.yml up -d

up-spark:
	docker-compose -f techstack/spark/docker-compose.yml up -d

up-ch:
	docker-compose -f techstack/click-house/compose/docker-compose.yml up -d

down-v:
	docker-compose -f techstack/mysql/docker-compose.yml down -v
	docker-compose -f techstack/kafka/compose/docker-compose.yml down -v
	docker-compose -f techstack/minIO/docker-compose.yml down -v	


down-mysql:
	docker-compose -f techstack/mysql/docker-compose.yml down -v

down-kafka:
	docker-compose -f techstack/kafka/compose/docker-compose.yml down -v

down-minio:
	docker-compose -f techstack/minIO/docker-compose.yml down -v

down-spark:
	docker-compose -f techstack/spark/docker-compose.yml down -v

down-ch:
	docker-compose -f techstack/click-house/compose/docker-compose.yml down -v
