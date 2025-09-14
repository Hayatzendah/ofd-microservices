#!/usr/bin/env bash
set -euo pipefail
BASE=${BASE:-http://localhost}
echo "Testing Customer login..."
curl -s -X POST "$BASE:8081/auth/login" -H "Content-Type: application/json" -d '{"email":"user@example.com","password":"pass"}' || true
echo "Fetching menu..."
curl -s "$BASE:8082/restaurants/res_987/menu" || true
echo "Creating order..."
curl -s -X POST "$BASE:8083/orders" -H "Content-Type: application/json" -d '{"customerId":"cst_12345","restaurantId":"res_987","items":[{"itemId":"it_1","qty":2}]}' || true
