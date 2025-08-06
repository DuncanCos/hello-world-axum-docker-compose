use axum::{response::IntoResponse, routing::get, Router};
use std::net::SocketAddr;

#[tokio::main]
async fn main() {
    // Crée une instance du router avec une route GET /
    let app = Router::new().route("/", get(root_handler));

    // Adresse de binding
    println!("server launched on http://0.0.0.1:8080");
    let listener = tokio::net::TcpListener::bind("0.0.0.0:8080").await.unwrap();
    axum::serve(
        listener,
        app.into_make_service_with_connect_info::<SocketAddr>(),
    )
    .await
    .unwrap();
}

// Handler pour la route GET /
async fn root_handler() -> impl IntoResponse {
    "Hello from Axum 0.8!"
}
