CI-demo

A small Python API with three routes: /, /quote and /health.

Run it:

    docker compose up -d --build
    curl localhost:8092/quote

Check it:

    ./check-routes.sh
