-- Seed data for local development against the embedded H2 database.
-- status_id 1 = active, 2 = deleted (soft delete).

INSERT INTO address (address1, city, state, zip) VALUES ('123 Main St', 'Asheville', 'NC', '28801');
INSERT INTO address (address1, city, state, zip) VALUES ('456 Oak Ave', 'Raleigh', 'NC', '27601');

INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Ada', 'Lovelace', 'ada@example.com', 1, 1);
INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Alan', 'Turing', 'alan@example.com', 1, 2);

-- Internet pioneers (address ids continue from the two seeds above).
INSERT INTO address (address1, city, state, zip) VALUES ('1600 Amphitheatre Pkwy', 'Reston', 'VA', '20190');
INSERT INTO address (address1, city, state, zip) VALUES ('32 Vassar St', 'Cambridge', 'MA', '02139');
INSERT INTO address (address1, city, state, zip) VALUES ('1895 Preston White Dr', 'Reston', 'VA', '20191');
INSERT INTO address (address1, city, state, zip) VALUES ('500 Pine St', 'Seattle', 'WA', '98101');
INSERT INTO address (address1, city, state, zip) VALUES ('3732 Boelter Hall', 'Los Angeles', 'CA', '90095');

INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Vint', 'Cerf', 'vint@example.com', 1, 3);
INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Tim', 'Berners-Lee', 'tim@example.com', 1, 4);
INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Bob', 'Kahn', 'bob@example.com', 1, 5);
INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Radia', 'Perlman', 'radia@example.com', 1, 6);
INSERT INTO person (first_name, last_name, email, status_id, address_id)
VALUES ('Leonard', 'Kleinrock', 'leonard@example.com', 1, 7);
