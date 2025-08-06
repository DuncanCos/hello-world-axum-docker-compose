# Étape 1 – builder optimisé via cargo-chef (caching des dépendances)
FROM lukemathwalker/cargo-chef:latest-rust-1 AS chef
WORKDIR /app
COPY . .
RUN cargo chef prepare --recipe-path recipe.json

FROM chef AS planner
RUN cargo chef cook --release --recipe-path recipe.json

# Étape 2 – build final
FROM rust:1.88-slim AS builder
WORKDIR /app
COPY --from=planner /app/target /app/target
COPY --from=planner /app/Cargo.toml /app/Cargo.toml
COPY . .
RUN cargo build --release

# Étape 3 – runtime minimal
FROM debian:bookworm-slim AS runtime
WORKDIR /app
COPY --from=builder /app/target/release/axum-hello .
EXPOSE 3000
ENV RUST_LOG=info
CMD ["./axum-hello"]
