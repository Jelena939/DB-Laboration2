drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner (
    owner_id int auto_increment primary key,
    name varchar(100) not null,
    phone varchar(20)
);

create table pet (
    pet_id int auto_increment primary key,
    name varchar(50) not null,
    owner_id int,
    species varchar(50),
    foreign key (owner_id) references owner (owner_id)
);
drop table pet;

create table visit (
    visit_id int auto_increment primary key,
    pet_id int not null,
    visit_date date not null,
    diagnosis varchar(100),
    fee int,
    foreign key (pet_id) references pet (pet_id)
);

insert into owner(name, phone)
values('Anna Berg', '070-111 11 11'),
      ('Erik Holm', '070-222 22 22'),
      ('Sara Lind', '070-333 33 33'),
      ('Jelena Ale', '070-444 44 44');

-- Kontrollerar vilka id ägarna får
select owner_id, name from owner order by owner_id;

insert into pet(name, owner_id, species)
values('Rex', 1, 'Hund'),
      ('Misse', 1, 'Katt'),
      ('Bella', 2, 'Hund'),
      ('Pelle', 3, 'Kanin'),
      ('Marquise', 4, 'Katt');

-- Kontrollerar vilka id djuren får.
select pet_id, name, owner_id, species from pet order by pet_id;

insert into visit(pet_id, visit_date, diagnosis, fee)
values(1, '2026-01-10', 'Vaccination', 450),
      (1, '2026-03-02', 'Kloklippning', 150),
      (2, '2026-02-14', 'Öroninflammation', 600),
      (3, '2026-01-20', 'Hälta', 800),
      (3, '2026-04-05', 'Kontroll', 300),
      (4, '2026-02-28', 'Tandkontroll', 350);
-- Kontrollerar visit-tabellen.
select pet_id, visit_date, diagnosis, fee from visit order by visit_id;

-- Kontrollerar antal ägare (4), djur (5) och besök (6)
select count(*) from owner;
select count(*) from pet;
select count(*) from visit;

-- lägger till unique-regel för tel nr
alter table owner
add constraint unique_owner_phone unique (phone);
-- Kontrollerar att regeln finns:
show create table owner;

-- lägger till check point för fee amount
alter table visit
add constraint check_visit_fee check (fee >= 0);
-- kontrollerar att regeln lagts till
show create table visit;
-- Bryter mot unique regeln med en befintlig tel nr. - insättningen blir avisad
insert into owner (name, phone)
values('Julia', '070-111 11 11');
-- Bryter mot foreign key-regeln med en obefintlig foreign key
insert into pet (name, owner_id, species)
values('Kex', 111, 'Hund');