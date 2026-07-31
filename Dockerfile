FROM rust

RUN rustup target add wasm32-unknown-unknown
RUN cargo install trunk --locked

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
