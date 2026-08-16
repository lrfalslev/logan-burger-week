-- Seed data for testing Burger Week 2026

-- Event
INSERT INTO events (id, year, startDate, endDate, isDraft)
VALUES (
  1,
  2026,
  '2026-08-10',
  '2026-08-17',
  0
);

-- Restaurants
INSERT INTO restaurants (id, name, address, latitude, longitude, logo)
VALUES
  (1, 'Alpha''s', '1258 Canyon Ridge Drive', 41.748921, -111.839422, 'temp-logo.jpg'),
  (2, 'Bravo Burgers', '347 West Pinecrest Lane', 41.747611, -111.841031, 'temp-logo.jpg'),
  (3, 'Charlie''s Delta', '2090 Heritage Hollow Court', 41.749204, -111.842155, 'temp-logo.jpg'),
  (4, 'E.F. Golf', '682 East Willow Bend Road', 41.746982, -111.839876, 'temp-logo.jpg'),
  (5, 'Hotel Indiana', '154 North Brookside Circle', 41.748455, -111.838741, 'temp-logo.jpg'),
  (6, 'Juliet''s', '980 Summit View Parkway', 41.749731, -111.840722, 'temp-logo.jpg'),
  (7, 'Kilo & Lima', '433 South Maple Terrace', 41.747356, -111.842601, 'temp-logo.jpg');

-- Burgers
INSERT INTO burgers (
  id,
  eventId,
  restaurantId,
  name,
  description,
  photo
)
VALUES
(
  1,
  1,
  1,
  'The Smokestack Supreme',
  'A towering blend of flame-grilled beef, smoked gouda, charred onion jam, and crispy pork belly. Finished with a drizzle of maple-bourbon glaze on a toasted brioche bun for a sweet-smoky knockout.',
  'https://placehold.co/400'
),
(
  2,
  1,
  2,
  'The Garden Crunch Melt',
  'A vibrant veggie patty topped with roasted red peppers, melted provolone, crunchy cucumber ribbons, and basil-lemon aioli. Served on a sunflower-seed bun for a fresh, bright bite.',
  'https://placehold.co/400'
),
(
  3,
  1,
  3,
  'Lava Ranch Fireburger',
  'A juicy smash patty layered with pepper jack, fried jalapeños, smoky bacon, and house lava ranch. Built on a butter-toasted potato bun that balances heat with creamy coolness.',
  'https://placehold.co/400'
),
(
  4,
  1,
  4,
  'The Big Dill Pickleback',
  'A beef patty stacked with sharp cheddar, fried pickle chips, dill-garlic slaw, and a tangy pickleback aioli. A crunchy, briny celebration for pickle lovers everywhere.',
  'https://placehold.co/400'
),
(
  5,
  1,
  5,
  'Midnight Mac Cruncher',
  'A late-night classic: seasoned beef topped with crispy bacon, creamy mac-and-cheese, toasted breadcrumbs, and smoky chipotle ketchup. All tucked inside a warm pretzel bun.',
  'https://placehold.co/400'
),
(
  6,
  1,
  6,
  'Sweet Heat Island Burger',
  'Caribbean-inspired beef patty with grilled pineapple, spicy mango chutney, coconut-lime crema, and shredded greens. Served on a fluffy Hawaiian roll for a tropical sweet-and-spicy combo.',
  'https://placehold.co/400'
),
(
  7,
  1,
  7,
  'Bourbon Blue Stacker',
  'A double-stack burger layered with bourbon-caramelized onions, creamy blue cheese, cracked pepper bacon, and a rich steakhouse glaze. Finished on a toasted artisan bun for bold, savory depth.',
  'https://placehold.co/400'
);
