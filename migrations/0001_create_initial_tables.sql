-- Migration number: 0001 	 2026-08-11T02:49:27.569Z
CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  token TEXT NOT NULL UNIQUE,
  role TEXT CHECK(role IN ('admin', 'user', 'host')) NOT NULL DEFAULT 'user'
);
CREATE INDEX IF NOT EXISTS users_token_idx ON users (token);

CREATE TABLE IF NOT EXISTS events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  year INTEGER NOT NULL UNIQUE,
  startDate TEXT NOT NULL,
  endDate TEXT NOT NULL,
  isDraft INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS restaurants (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  address TEXT NOT NULL,
  latitude REAL NOT NULL,
  longitude REAL NOT NULL,
  logo TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS burgers (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  eventId INTEGER NOT NULL,
  restaurantId INTEGER NOT NULL,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  photo TEXT NOT NULL,
  FOREIGN KEY (eventId) REFERENCES events(id) ON DELETE CASCADE,
  FOREIGN KEY (restaurantId) REFERENCES restaurants(id) ON DELETE CASCADE,
  UNIQUE(eventId, restaurantId)
);
CREATE INDEX IF NOT EXISTS burgers_event_rest_idx ON burgers(eventId, restaurantId);