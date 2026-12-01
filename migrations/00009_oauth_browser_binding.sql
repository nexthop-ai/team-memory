-- +goose Up
-- An authorization request belongs to the browser that opened
-- /oauth/authorize: browser_hash is the SHA-256 of that browser's cookie,
-- checked at consent, at the upstream callback and before a code is issued.
-- Requests in flight during the upgrade have none and must be restarted.
-- code_issued is set once, with the request's only authorization code, and
-- stays set after the code is redeemed or burned.
ALTER TABLE oauth_auth_requests
    ADD COLUMN browser_hash text NOT NULL DEFAULT '',
    ADD COLUMN code_issued  boolean NOT NULL DEFAULT false;
