DROP TABLE IF EXISTS postgres.public.ORDERS;
DROP TABLE IF EXISTS postgres.public.CUSTOMERS;

CREATE TABLE postgres.public.CUSTOMERS (
                           id BIGSERIAL PRIMARY KEY,
                           name VARCHAR(100) NOT NULL,
                           surname VARCHAR(100) NOT NULL,
                           age INT CHECK (age >= 0),
                           phone_number VARCHAR(20)
);

CREATE TABLE postgres.public.ORDERS (
                        id BIGSERIAL PRIMARY KEY,
                        date DATE NOT NULL,
                        customer_id BIGINT NOT NULL,
                        product_name VARCHAR(255) NOT NULL,
                        amount DECIMAL(10, 2) NOT NULL,
                        FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id) ON DELETE CASCADE
);