DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id          BIGSERIAL PRIMARY KEY,
    customer_id INTEGER       NOT NULL,
    status      TEXT          NOT NULL,
    total       NUMERIC(10,2) NOT NULL,
    created_at  TIMESTAMPTZ   NOT NULL
);
