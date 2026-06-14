-- Seed data for local development against the embedded H2 database.
-- status_id 1 = active, 2 = deleted (soft delete).

INSERT INTO address (address1, city, state, zip) VALUES ('123 Main St', 'Asheville', 'NC', '28801');
INSERT INTO address (address1, city, state, zip) VALUES ('456 Oak Ave', 'Raleigh', 'NC', '27601');

INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Ada', 'Lovelace', 'ada@example.com', 1, 1);
INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Alan', 'Turing', 'alan@example.com', 1, 2);
