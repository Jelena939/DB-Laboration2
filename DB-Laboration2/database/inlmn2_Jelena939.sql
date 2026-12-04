-- Del A: Normalisering (LR 2)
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
    name varchar(50) not null, -- här skulle jag haft pet_name hellre
    owner_id int,
    species varchar(50),
    foreign key (owner_id) references owner (owner_id)
);
-- drop table pet;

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

-- Kontrollerar vilka id ägarna får:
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

-- DelB. Skydda data (LR 4)
-- pet.name är redan not null;
-- lägger till unique-regel för tel nr:
alter table owner
add constraint unique_owner_phone unique (phone);

-- Bocken blivit grön men jag kontrollerar extra att regeln lagts till med:
show create table owner;

-- lägger till check-point för fee amount:
alter table visit
add constraint check_visit_fee check (fee >= 0);

-- kontrollerar att regeln lagts till:
show create table visit;

-- Bryter mot unique-regeln med en befintlig tel nr: insättningen blir avisad
insert into owner (name, phone)
values('Julia', '070-111 11 11');

-- Bryter mot foreign key-regeln med en obefintlig foreign key:
insert into pet (name, owner_id, species)
values('Kex', 111, 'Hund');

start transaction;

insert into owner (name, phone)
values ('Julia', '070-555 55 55');

-- Jag använder dynamiskt det nya ägar-id:
set @julia_id = last_insert_id();

update pet set owner_id = @julia_id where pet_id = 2;

-- kontrollerar att det blivit rätt: Misse (id 2) får ägare id 6.
select pet_id, name, owner_id from pet where pet_id = 2;
commit;

-- Julia har fått id-6 istället för id 5, vad jag trodde. Detta måste bero på att
-- jag har redan förbrukat id 5 när jag testade att bryta mot unique-regeln och
-- skapade en insert med Julia. MySQL använder inte id som redan tilldelats en gång
-- även om kommandot inte lede till en godkänd insats.
-- Kontrollerar hur många owners vi har och får 5 ägare, vilket är rätt.
select count(*) from owner;

show create table pet;
