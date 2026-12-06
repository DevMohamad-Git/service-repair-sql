SELECT
    technician_id,
    full_name,
    specialty,
    hourly_rate,
    hire_date
FROM technicians
WHERE is_active = TRUE
ORDER BY hourly_rate ASC, full_name ASC;

SELECT
    r.request_id,
    c.full_name AS customer_name,
    t.full_name AS technician_name,
    s.service_name,
    ri.quantity,
    (ri.quantity * ri.unit_price) AS line_total,
    p.amount AS total_paid_amount
FROM requests r
INNER JOIN customers c ON c.customer_id = r.customer_id
INNER JOIN technicians t ON t.technician_id = r.technician_id
INNER JOIN request_items ri ON ri.request_id = r.request_id
INNER JOIN services s ON s.service_id = ri.service_id
INNER JOIN payments p ON p.request_id = r.request_id
WHERE r.status = 'COMPLETED'
  AND p.payment_status = 'PAID'
ORDER BY r.request_id ASC, ri.item_id ASC;

SELECT
    r.request_id,
    c.full_name AS customer_name,
    r.request_date,
    r.status,
    r.address
FROM requests r
INNER JOIN customers c ON c.customer_id = r.customer_id
LEFT JOIN technicians t ON t.technician_id = r.technician_id
WHERE t.technician_id IS NULL
ORDER BY r.request_date ASC;

SELECT
    t.technician_id,
    t.full_name AS technician_name,
    t.specialty,
    t.is_active
FROM technicians t
LEFT JOIN requests r ON r.technician_id = t.technician_id
WHERE r.request_id IS NULL
ORDER BY t.technician_id ASC;

SELECT
    sc.category_id,
    sc.category_name,
    COUNT(ri.item_id) AS completed_item_count,
    COALESCE(SUM(ri.quantity * ri.unit_price), 0.00) AS total_revenue
FROM service_categories sc
LEFT JOIN services s ON s.category_id = sc.category_id
LEFT JOIN (request_items ri INNER JOIN requests r ON r.request_id = ri.request_id AND r.status = 'COMPLETED')
    ON ri.service_id = s.service_id
GROUP BY sc.category_id, sc.category_name
ORDER BY total_revenue DESC, sc.category_name ASC;

SELECT
    t.technician_id,
    t.full_name AS technician_name,
    COUNT(rv.review_id) AS review_count,
    ROUND(AVG(rv.rating), 2) AS avg_rating
FROM technicians t
INNER JOIN requests r ON r.technician_id = t.technician_id
INNER JOIN reviews rv ON rv.request_id = r.request_id
GROUP BY t.technician_id, t.full_name
ORDER BY avg_rating DESC, review_count DESC, t.full_name ASC;

SELECT
    c.customer_id,
    c.full_name AS customer_name,
    c.city,
    COUNT(r.request_id) AS total_requests
FROM customers c
LEFT JOIN requests r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY total_requests DESC, c.full_name ASC;

SELECT
    t.technician_id,
    t.full_name AS technician_name,
    COUNT(rv.review_id) AS review_count,
    ROUND(AVG(rv.rating), 2) AS avg_rating
FROM technicians t
INNER JOIN requests r ON r.technician_id = t.technician_id
INNER JOIN reviews rv ON rv.request_id = r.request_id
GROUP BY t.technician_id, t.full_name
HAVING AVG(rv.rating) > 4
ORDER BY avg_rating DESC, t.full_name ASC;

SELECT
    c.customer_id,
    c.full_name AS customer_name,
    c.city,
    COUNT(r.request_id) AS request_count
FROM customers c
LEFT JOIN requests r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name, c.city
HAVING COUNT(r.request_id) > (
    SELECT AVG(customer_req_count)
    FROM (
        SELECT COUNT(r2.request_id) AS customer_req_count
        FROM customers c2
        LEFT JOIN requests r2 ON r2.customer_id = c2.customer_id
        GROUP BY c2.customer_id
    ) AS customer_totals
)
ORDER BY request_count DESC, c.full_name ASC;

SELECT
    request_id,
    customer_id,
    technician_id,
    status,
    address
FROM requests
WHERE request_id = 8
  AND status = 'PENDING';

BEGIN;

UPDATE requests
SET
    status = 'ASSIGNED',
    technician_id = 3
WHERE request_id = 8
  AND status = 'PENDING';

COMMIT;

SELECT
    request_id,
    customer_id,
    technician_id,
    status,
    address
FROM requests
WHERE request_id = 8;

SELECT
    service_id,
    service_name,
    base_price
FROM services
WHERE service_name = 'Thermostat Calibration';

BEGIN;

UPDATE services
SET base_price = ROUND(base_price * 1.10, 2)
WHERE service_name = 'Thermostat Calibration';

COMMIT;

SELECT
    service_id,
    service_name,
    base_price
FROM services
WHERE service_name = 'Thermostat Calibration';

BEGIN;

INSERT INTO customers (full_name, phone, email, city)
VALUES ('Temp Test Customer', '+1-503-555-0199', 'temp.delete.demo@example.com', 'Portland');

SELECT
    customer_id,
    full_name,
    phone,
    email,
    city
FROM customers
WHERE email = 'temp.delete.demo@example.com';

DELETE FROM customers
WHERE email = 'temp.delete.demo@example.com';

SELECT
    customer_id,
    full_name,
    phone,
    email,
    city
FROM customers
WHERE email = 'temp.delete.demo@example.com';

COMMIT;
