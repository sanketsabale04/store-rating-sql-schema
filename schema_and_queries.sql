CREATE TABLE users (
    user_id       INT PRIMARY KEY AUTO_INCREMENT,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    address       VARCHAR(400),
    role          VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN', 'USER', 'STORE_OWNER')),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stores (
    store_id      INT PRIMARY KEY AUTO_INCREMENT,
    store_name    VARCHAR(120) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    address       VARCHAR(400) NOT NULL,
    owner_id      INT NOT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_store_owner FOREIGN KEY (owner_id)
        REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE ratings (
    rating_id     INT PRIMARY KEY AUTO_INCREMENT,
    user_id       INT NOT NULL,
    store_id      INT NOT NULL,
    rating_value  INT NOT NULL CHECK (rating_value BETWEEN 1 AND 5),
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_rating_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_rating_store FOREIGN KEY (store_id)
        REFERENCES stores(store_id) ON DELETE CASCADE,
    CONSTRAINT uq_user_store_rating UNIQUE (user_id, store_id)
);

CREATE INDEX idx_stores_name ON stores(store_name);
CREATE INDEX idx_ratings_store ON ratings(store_id);

SELECT
    s.store_id,
    s.store_name,
    s.address,
    ROUND(COALESCE(AVG(r.rating_value), 0), 2) AS overall_rating,
    COUNT(r.rating_id) AS total_reviews,
    ur.rating_value AS user_submitted_rating
FROM stores s
LEFT JOIN ratings r ON s.store_id = r.store_id
LEFT JOIN ratings ur ON s.store_id = ur.store_id AND ur.user_id = 101
WHERE s.store_name LIKE '%Pune%' OR s.address LIKE '%Pune%'
GROUP BY s.store_id, s.store_name, s.address, ur.rating_value
ORDER BY overall_rating DESC;

INSERT INTO ratings (user_id, store_id, rating_value)
VALUES (101, 12, 5)
ON DUPLICATE KEY UPDATE
    rating_value = VALUES(rating_value),
    updated_at = CURRENT_TIMESTAMP;

SELECT
    u.full_name AS customer_name,
    u.email AS customer_email,
    r.rating_value,
    r.updated_at AS rated_on
FROM ratings r
INNER JOIN users u ON r.user_id = u.user_id
WHERE r.store_id = 12
ORDER BY r.updated_at DESC;

SELECT
    (SELECT COUNT(*) FROM users) AS total_users,
    (SELECT COUNT(*) FROM stores) AS total_stores,
    (SELECT COUNT(*) FROM ratings) AS total_ratings;