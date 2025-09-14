# Online Food Delivery – Microservices (Chapter 5)

This repository hosts a minimal, GitHub-ready starter for the Chapter 5 Running Project.
It aligns with the Chapter 4 system (Online Food Delivery) and includes:
- Selected communication technologies (REST/GraphQL/Kafka; optional gRPC)
- Explicit message schemas (OpenAPI stubs, Avro, Proto)
- Docker Compose for local development (Kafka + services placeholders)

## Services (placeholders)
- `customer-service` – REST (login/profile/addresses)
- `restaurant-service` – REST (menus/availability)
- `order-service` – REST + Kafka producer (order events)
- `payment-service` – REST (optional gRPC)
- `delivery-service` – Kafka producer (delivery status)
- `api-gateway` – GraphQL (edge)

## How to run (local)
1) Copy `.env.example` to `.env` and adjust values if needed.
2) Start infra + placeholders:
```bash
docker compose up -d
```
3) (When services are ready) Test endpoints:
```bash
bash scripts/test.sh
```

## Topics
- `orders.events.order.created`
- `orders.events.order.status.changed`
- `delivery.events.delivery.assigned`
- `delivery.events.delivery.status.updated`

## Schemas
- Avro event definitions in `schemas/avro/`
- Payment gRPC in `schemas/proto/payments.proto`
- REST OpenAPI stubs in `schemas/openapi/`

## Next steps
- Build/publish your Spring Boot images (e.g., `ghcr.io/Hayatzendah/<service>:latest`).
- Update `docker-compose.yml` image names and environment variables.
- Put this repo link inside your Chapter 5 Running Project PDF.
