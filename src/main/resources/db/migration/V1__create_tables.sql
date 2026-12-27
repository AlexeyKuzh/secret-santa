CREATE TABLE users(
    id              BIGSERIAL PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    password_hash   VARCHAR(100) NOT NULL,
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);
CREATE TABLE rooms(
    id              BIGSERIAL PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    owner_id        BIGINT NOT NULL REFERENCES users(id),
    invite_code     VARCHAR(10) NOT NULL UNIQUE,
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);
CREATE TABLE room_members(
    id              BIGSERIAL PRIMARY KEY,
    room_id         BIGINT NOT NULL REFERENCES rooms(id),
    user_id         BIGINT NOT NULL REFERENCES users(id),
    wish            VARCHAR(255),
    UNIQUE (room_id, user_id)
);
CREATE TABLE assignments(
    id              BIGSERIAL PRIMARY KEY,
    room_id         BIGINT NOT NULL REFERENCES rooms(id),
    giver_id        BIGINT NOT NULL REFERENCES users(id),
    receiver_id     BIGINT NOT NULL REFERENCES users(id),
    UNIQUE (room_id, giver_id),
    UNIQUE (room_id, receiver_id),
    CHECK  (giver_id <> receiver_id)
);