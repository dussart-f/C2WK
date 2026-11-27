# --- Étape 1 : compilation ---
FROM gcc:14.2.0 AS builder

WORKDIR /src
COPY main.cpp .
RUN g++ -static -o main main.cpp

# --- Étape 2 : exécution ---
FROM debian:stable-slim

WORKDIR /app
COPY --from=builder /src/main .

CMD ["./main"]