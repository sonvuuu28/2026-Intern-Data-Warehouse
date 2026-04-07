.PHONY: up down up-mysql up-kafka up-minio down-mysql down-kafka down-minio

up: up-mysql up-kafka up-minio

down: down-mysql down-kafka down-minio

build-spark:
	docker-compose -f techstack/spark/docker-compose.yml build

build-superset:
	docker-compose -f techstack/superset/docker-compose.yml build

up:
	make up-mysql
	make up-minio
	make up-kafka
	make up-spark
	make up-ch
	make up-postgres
	make up-superset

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

up-postgres:
	docker-compose -f techstack/postgres/docker-compose.yml up -d

up-superset:
	docker-compose -f techstack/superset/docker-compose.yml up -d

down:
	docker-compose -f techstack/mysql/docker-compose.yml down
	docker-compose -f techstack/kafka/compose/docker-compose.yml down
	docker-compose -f techstack/minIO/docker-compose.yml down	
	docker-compose -f techstack/spark/docker-compose.yml down	
	docker-compose -f techstack/click-house/compose/docker-compose.yml down
	docker-compose -f techstack/postgres/docker-compose.yml down
	docker-compose -f techstack/superset/docker-compose.yml down

down-v:
	docker-compose -f techstack/mysql/docker-compose.yml down -v
	docker-compose -f techstack/kafka/compose/docker-compose.yml down -v
	docker-compose -f techstack/minIO/docker-compose.yml down -v	
	docker-compose -f techstack/spark/docker-compose.yml down -v	
	docker-compose -f techstack/click-house/compose/docker-compose.yml down -v
	docker-compose -f techstack/postgres/docker-compose.yml down -v
	docker-compose -f techstack/superset/docker-compose.yml down -v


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

down-postgres:
	docker-compose -f techstack/postgres/docker-compose.yml down -v

down-superset:
	docker-compose -f techstack/superset/docker-compose.yml down -v


