INSERT INTO postgres.public.CUSTOMERS (name, surname, age, phone_number) VALUES
                                                             ('Alexey', 'Ivanov', 30, '+79001234567'),
                                                             ('Ivan', 'Petrov', 25, '+79007654321'),
                                                             ('Maria', 'Sidorova', 28, '+79000000000');

INSERT INTO postgres.public.ORDERS (date, customer_id, product_name, amount) VALUES
                                                                 ('2024-01-15', 1, 'Laptop', 999.99),
                                                                 ('2024-02-20', 1, 'Wireless Mouse', 25.50),
                                                                 ('2024-03-10', 2, 'Mechanical Keyboard', 75.00),
                                                                 ('2024-04-05', 3, 'Monitor', 299.99);