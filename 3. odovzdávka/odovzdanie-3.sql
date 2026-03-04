drop table if exists "Rozvrh" cascade;
create table "Rozvrh"
(
    id_rozvrhu int primary key,
    ak_rok     int not null,
    semester   varchar(30) not null
);

drop table if exists "Učiteľ" cascade;
create table "Učiteľ"
(
    id_učiteľa             int primary key,
    pracovný_email_učiteľa varchar(40) unique not null,
    tel_číslo              varchar(20) unique not null,
    krstné_meno            varchar(30) not null,
    priezvisko             varchar(30) not null,
    priezvisko_za_slobodna varchar(30)
);

drop table if exists "Stupeň_štúdia" cascade;
create table "Stupeň_štúdia"
(
    id_stupňa_štúdia    int primary key,
    názov_stupňa_štúdia varchar(30) not null,
    skratka             varchar(10) not null,
    dĺžka_štúdia        int not null
);


drop table if exists "Titul" cascade;
create table "Titul"
(
    názov_titulu varchar(30) primary key,
    skratka      varchar(10) unique not null
);

drop table if exists "Adresa_budovy" cascade;
create table "Adresa_budovy"
(
    id_adresy_budovy int primary key,
    ulica            varchar(30) not null,
    číslo_budovy     int not null
);

drop table if exists "Dátum_narodenia" cascade;
create table "Dátum_narodenia"
(
    id_dátumu        int primary key,
    deň_narodenia    int not null,
    mesiac_narodenia int not null,
    rok_narodenia    int not null
);

drop table if exists "Jazyk_výučby" cascade;
create table "Jazyk_výučby"
(
    id_jazyka int primary key ,
    jazyk varchar(30) not null
);

drop table if exists "Krajina" cascade;
create table "Krajina"
(
  id_krajiny int primary key ,
  názov_krajiny varchar(40) not null
);

drop table if exists "Adresa_študenta" cascade;
create table "Adresa_študenta"
(
    id_adresy_študenta int primary key,
    mesto              varchar(30) not null,
    ulica              varchar(30) not null,
    psč                int not null,
    id_krajiny         int not null,
    foreign key (id_krajiny) references "Krajina"(id_krajiny)
);

drop table if exists "Typ_predmetu" cascade;
create table "Typ_predmetu"
(
  id_typu_predmetu int primary key,
  názov_typu_predmetu varchar(30) not null
);

drop table if exists "učiteľ_má_titul" cascade;
create table "učiteľ_má_titul"
(
    id_učiteľa int not null,
    názov_titulu varchar(30) not null,
    primary key (id_učiteľa, názov_titulu),
    foreign key (id_učiteľa) references "Učiteľ" (id_učiteľa),
    foreign key (názov_titulu) references "Titul"(názov_titulu)
);

drop table if exists "Budova" cascade;
create table "Budova"
(
    id_budovy        varchar(15) primary key,
    názov_budovy     varchar(30) not null,
    id_adresy_budovy int not null,
    foreign key (id_adresy_budovy) references "Adresa_budovy"(id_adresy_budovy)
);

drop table if exists "Fakulta" cascade;
create table "Fakulta"
(
    názov_fakulty varchar(50) primary key,
    dekan         varchar(40) not null,
    id_budovy     varchar(15) not null,
    foreign key (id_budovy) references "Budova"(id_budovy)
);

drop table if exists "Miestnosť" cascade;
create table "Miestnosť"
(
    číslo_miestnosti    int not null,
    kapacita_miestnosti int not null,
    poschodie           int not null,
    blok                varchar(5),
    typ_miestnosti      varchar(20) not null,
    id_budovy           varchar(15) not null,
    primary key (číslo_miestnosti, id_budovy),
    foreign key (id_budovy) references "Budova"(id_budovy)
);

drop table if exists "Odbor" cascade;
create table "Odbor"
(
    názov_odboru  varchar(50) primary key,
    popis_odboru  varchar(400) not null,
    názov_fakulty varchar(50) not null,
    foreign key (názov_fakulty) references "Fakulta"(názov_fakulty)
);

drop table if exists "učitel_sídli_v" cascade;
create table "učitel_sídli_v"
(
    id_učiteľa       int not null,
    číslo_miestnosti int not null,
    id_budovy        varchar(15) not null,
    primary key (id_učiteľa, číslo_miestnosti, id_budovy),
    foreign key (id_učiteľa) references "Učiteľ" (id_učiteľa),
    foreign key (číslo_miestnosti, id_budovy) references "Miestnosť"(číslo_miestnosti, id_budovy)
);

drop sequence if exists student_seq cascade;
create sequence student_seq;
drop table if exists "Študent" cascade;
create table "Študent"
(
    id_študenta               int primary key,
    krstné_meno               varchar(30) not null,
    priezvisko                varchar(30) not null,
    študentský_email_študenta varchar(90) unique not null,
    priezvisko_za_slobodna    varchar(30),
    tel_číslo                 varchar(20) unique not null,
    ročník                    int not null,
    id_rozvrhu                int not null,
    názov_odboru              varchar(30) not null,
    id_stupňa_štúdia          int not null,
    id_adresy_študenta        int not null,
    id_dátumu                 int not null,
    id_jazyka                 int not null,
    foreign key (id_rozvrhu) references "Rozvrh" (id_rozvrhu),
    foreign key (názov_odboru) references "Odbor"(názov_odboru),
    foreign key (id_stupňa_štúdia) references "Stupeň_štúdia"(id_stupňa_štúdia),
    foreign key (id_adresy_študenta) references "Adresa_študenta"(id_adresy_študenta),
    foreign key (id_dátumu) references "Dátum_narodenia"(id_dátumu),
    foreign key (id_jazyka) references "Jazyk_výučby"(id_jazyka)
);

drop table if exists "Katedra" cascade;
create table "Katedra"
(
    názov_katedry     varchar(40) primary key,
    vedúci_katedry    varchar(80) not null,
    zameranie_katedry varchar(400) not null,
    názov_odboru      varchar(40) not null,
    foreign key (názov_odboru) references "Odbor"(názov_odboru)
);

drop table if exists "učiteľ_spadá_pod" cascade;
create table "učiteľ_spadá_pod"
(
    id_učiteľa    int not null,
    názov_katedry varchar(40) not null,
    primary key (id_učiteľa, názov_katedry),
    foreign key (id_učiteľa) references "Učiteľ" (id_učiteľa),
    foreign key (názov_katedry) references "Katedra"(názov_katedry)
);

drop table if exists "Predmet" cascade;
create table "Predmet"
(
    id_predmetu       int primary key,
    názov_predmetu    varchar(40) not null,
    kapacita_predmetu int not null,
    počet_kreditov    int not null,
    názov_katedry     varchar(40) not null,
    foreign key (názov_katedry) references "Katedra"(názov_katedry)
);

drop table if exists "Študíjna_skupina" cascade;
create table "Študíjna_skupina"
(
    id_skupiny       int primary key,
    kapacita_skupiny int not null,
    číslo_skupiny    int not null,
    id_predmetu      int not null,
    foreign key (id_predmetu) references "Predmet"(id_predmetu)
);

drop table if exists "učiteľ_vyučuje" cascade;
create table "učiteľ_vyučuje"
(
    id_predmetu int not null,
    id_učiteľa  int not null,
    primary key (id_predmetu, id_učiteľa),
    foreign key (id_predmetu) REFERENCES "Predmet"(id_predmetu),
    foreign key (id_učiteľa) REFERENCES "Učiteľ" (id_učiteľa)
);

drop table if exists "predmet_patrí_do" cascade;
create table "predmet_patrí_do"
(
    id_rozvrhu  int not null,
    id_predmetu int not null,
    primary key (id_rozvrhu, id_predmetu),
    foreign key (id_rozvrhu) references "Rozvrh" (id_rozvrhu),
    foreign key (id_predmetu) references "Predmet"(id_predmetu)
);

drop table if exists "predmet_sa_vyučuje_v" cascade;
create table "predmet_sa_vyučuje_v"
(
    deň_týždňa       varchar(10) not null,
    od_kedy          int not null,
    do_kedy          int not null,
    id_predmetu      int not null,
    číslo_miestnosti int not null,
    id_budovy        varchar(15) not null,
    primary key (id_predmetu, číslo_miestnosti, id_budovy),
    foreign key (id_predmetu) references "Predmet"(id_predmetu),
    foreign key (číslo_miestnosti, id_budovy) references "Miestnosť"(číslo_miestnosti, id_budovy)
);

drop table if exists "študent_patrí_do_skupiny" cascade;
create table "študent_patrí_do_skupiny"
(
    id_študenta int not null,
    id_skupiny  int not null,
    primary key (id_študenta, id_skupiny),
    foreign key (id_študenta) references "Študent"(id_študenta),
    foreign key (id_skupiny) references "Študíjna_skupina"(id_skupiny)
);

drop table if exists "predmet_má_typ_predmetu" cascade;
create table "predmet_má_typ_predmetu"
(
  id_typu_predmetu int not null,
  id_predmetu int not null,
  primary key (id_typu_predmetu, id_predmetu),
  foreign key (id_typu_predmetu) references "Typ_predmetu"(id_typu_predmetu),
  foreign key (id_predmetu) references "Predmet"(id_predmetu)
);





------------------------------------------
------------------------------------------
--Pohľad s Množinovou Operáciou
--Príklad pohľadu, ktorý vráti predmety, ktoré sú v rozvrhu 2023 a nie sú v rozvrhu 2024:
create or replace view "PredmetyLenVRozvrhu2023" as
select id_predmetu, názov_predmetu
from "Predmet"
where id_predmetu in (
    select id_predmetu from "predmet_patrí_do" where id_rozvrhu in (select id_rozvrhu from "Rozvrh" where ak_rok = 2023)
    except
    select id_predmetu from "predmet_patrí_do" where id_rozvrhu in (select id_rozvrhu from "Rozvrh" where ak_rok = 2024)
);

--Pohľad s Vnorenými Poddopytmi
--Príklad pohľadu, ktorý ukazuje študentov, ktorí sú zapísaní do predmetu s viac ako 40 kapacitou: TCHEBA OPCHAVIT
create or replace view "študentivpredmetochsnad40kapacitou" as
select
    s.id_študenta,
    s.krstné_meno,
    s.priezvisko,
    p.názov_predmetu
from
    "Študent" s
join
    "študent_patrí_do_skupiny" spds on s.id_študenta = spds.id_študenta
join
    "Študíjna_skupina" ss on spds.id_skupiny = ss.id_skupiny
join
    "Predmet" p on ss.id_predmetu = p.id_predmetu
where
    p.id_predmetu in (select id_predmetu from "Predmet" where kapacita_predmetu > 40);

------------

--Funkcia
--Príklad funkcie na výpočet priemernej kapacity miestností:
create or replace function priemerna_kapacita_miestnosti()
returns float as $$
declare
    priemer float;
begin
    select AVG(kapacita_miestnosti) into priemer from "Miestnosť";
    return priemer;
end;
$$ language plpgsql;

--Storovaná Procedúra
--Príklad procedúry pre získanie počtu študentov v danom ročníku:
create or replace function pocet_studentov_v_rocniku(p_rocnik int)
returns table (rocnik int, pocet_studentov int) as $$
begin
    return query
    select ročník, COUNT(*) from "Študent"
    where ročník = p_rocnik
    group by ročník;
end;
$$ language plpgsql;
--------------
--Triger nad Pohľadom
--Tento kód zabezpečuje, že akékoľvek pokusy o aktualizáciu záznamov študentov cez pohľad "ŠtudentiSPriezviskomZaSlobodna" budú obsahovať len študentov s platným emailom.


-- Vytvorenie pohľadu
create or replace view "ŠtudentiSPriezviskomZaSlobodna" as
select id_študenta, krstné_meno, priezvisko, priezvisko_za_slobodna, študentský_email_študenta
from "Študent"
where priezvisko_za_slobodna is not null;

-- Vytvorenie funkcie, ktorá bude vykonávať kontrolu a úpravy
create or replace function process_student_update()
returns trigger as $$
begin
    -- Kontrola, či email obsahuje @ symbol
    if NEW.študentský_email_študenta not like '%@%' then
        RAISE EXCEPTION 'Neplatný email!';
    end if;

    -- Vykonanie aktualizácie v základnej tabuľke
    update "Študent"
    set
        krstné_meno = NEW.krstné_meno,
        priezvisko = NEW.priezvisko,
        študentský_email_študenta = NEW.študentský_email_študenta,
        priezvisko_za_slobodna = NEW.priezvisko_za_slobodna
    where id_študenta = NEW.id_študenta;

    return NEW;
end;
$$ language plpgsql;

-- Vytvorenie INSTEAD OF triggeru pre pohľad
create trigger trigger_student_view_update
instead of update on "ŠtudentiSPriezviskomZaSlobodna"
for each row
execute function process_student_update();


---------------
--Sekvencia a Trigre na Autoinkrementáciu
--Príklady pre tabuľku "Študent" (podobne môžete aplikovať na ostatné tabuľky):

create or replace function update_student_id()
returns trigger as $$
begin
    NEW.id_študenta := nextval('student_seq');
    return NEW;
end;
$$ language plpgsql;

create trigger trigger_student_id
before insert on "Študent"
for each row execute function update_student_id();




/*____________________________*/

-- Naplnenie databázy

-- Tabuľka Rozvrh
insert into "Rozvrh" (id_rozvrhu, ak_rok, semester)
values
(1, 2023, 'Letný'),
(2, 2023, 'Zimný'),
(3, 2024, 'Letný'),
(4, 2024, 'Zimný'),
(5, 2025, 'Letný');

-- Tabuľka Učiteľ
insert into "Učiteľ" (id_učiteľa, pracovný_email_učiteľa, tel_číslo, krstné_meno, priezvisko, priezvisko_za_slobodna)
values
(1, 'adam.petrovic@tuke.sk', '+421 52 9013574', 'Adam', 'Petrovič', NULL),
(2, 'anna.potocna@tuke.sk', '+421 53 8928773', 'Anna', 'Potočná', 'Máchalová'),
(3, 'frantisek.pramen@tuke.sk', '+421 57 4113922', 'František', 'Prameň', NULL),
(4, 'gabriela.bystra@tuke.sk', '+421 51 7013574', 'Gabriela', 'Bystrá', NULL),
(5, 'martina.okolicka@tuke.sk', '+421 59 9028344', 'Martina', 'Okolická', 'Bystrá');

-- Tabuľka Stupeň_štúdia
insert into "Stupeň_štúdia" (id_stupňa_štúdia, názov_stupňa_štúdia, skratka, dĺžka_štúdia)
values
(1, 'Bakalársky', 'Bc.', 3),
(2, 'Inžiniersky', 'Ing.', 2),
(3, 'Doktorandský', 'Dr.', 4),
(4, 'Magisterský', 'Mgr.', 2),
(5, 'Bakalársky', 'Bc.', 3);

-- Tabuľka Titul
insert into "Titul" (názov_titulu, skratka)
values
('Doktor filizofie', 'PhD.'),
('Magister', 'Mgr.'),
('Bakalár', 'Bc.'),
('Inžinier', 'Ing.'),
('Doktor', 'Dr.');

-- Tabuľka Adresa_budovy
insert into "Adresa_budovy" (id_adresy_budovy, ulica, číslo_budovy)
values
(1, 'Hlavná', 123),
(2, 'Námestie SNP', 45),
(3, 'Mierová', 78),
(4, 'Školská', 56),
(5, 'Hviezdoslavova', 32);

-- Tabuľka Dátum_narodenia
insert into "Dátum_narodenia" (id_dátumu, deň_narodenia, mesiac_narodenia, rok_narodenia)
values
(1, 15, 5, 1990),
(2, 20, 9, 1985),
(3, 10, 3, 2000),
(4, 5, 11, 1978),
(5, 25, 7, 1995);

-- Tabuľka Jazyk_výučby
insert into "Jazyk_výučby" (id_jazyka, jazyk)
values
(1, 'Slovenský'),
(2, 'Anglický'),
(3, 'Nemecký'),
(4, 'Český'),
(5, 'Polský');

-- Tabuľka Krajina
insert into "Krajina" (id_krajiny, názov_krajiny) values
(1, 'Slovensko'),
(2, 'Česká republika'),
(3, 'Maďarsko'),
(4, 'Rakúsko'),
(5, 'Poľsko');

-- Tabuľka Adresa_študenta
insert into "Adresa_študenta" (id_adresy_študenta, mesto, ulica, psč, id_krajiny) values
(1, 'Bratislava', 'Hlavná', 81101, 1),
(2, 'Košice', 'Mierová', 04001, 1),
(3, 'Praha', 'Václavské námestí', 11000, 2),
(4, 'Budapešť', 'Andrássy út', 1062, 3),
(5, 'Warszawa', 'Nowy Świat', 00-001, 5);

-- Tabuľka Typ_predmetu
insert into "Typ_predmetu" (id_typu_predmetu, názov_typu_predmetu) values
(1, 'Cvičenie'),
(2, 'Prednáška'),
(3, 'Seminár'),
(4, 'Praktikum'),
(5, 'Laboratórne cvičenie');

-- Tabuľka učiteľ_má_titul
insert into "učiteľ_má_titul" (id_učiteľa, názov_titulu) values
(1, 'Magister'),
(2, 'Doktor filizofie'),
(3, 'Bakalár'),
(4, 'Inžinier'),
(5, 'Doktor');

-- Tabuľka Budova
insert into "Budova" (id_budovy, názov_budovy, id_adresy_budovy)
values
('PK6', 'Počítačové centrum FEI', 1),
('L9', 'Hlavná budova TU', 2),
('PK4', 'Aula fyziky TU', 3),
('PK2', 'Katedra fyziky TU', 4),
('BN5', 'Združené posluchárne', 5);

-- Tabuľka Fakulta
insert into "Fakulta" (názov_fakulty, dekan, id_budovy)
values
('Fakulta elektrotechniky a informatiky', 'Liberios Vokorokos', 'PK6'),
('Strojnícka fakulta', 'Jozef Živčák', 'L9'),
('Stavebná fakulta', 'Peter Mésároš', 'PK4'),
('Fakulta umení', 'Ján Kanócz', 'PK2'),
('Ekonomická fakulta', 'Michal Šoltés', 'BN5');

-- Tabuľka Miestnosť
insert into "Miestnosť" (číslo_miestnosti, kapacita_miestnosti, poschodie, blok, typ_miestnosti, id_budovy)
values
(101, 50, 1, NULL, 'prednášková', 'PK6'),
(201, 30, 2, NULL, 'prednášková', 'L9'),
(301, 40, 3, 'A', 'cvičebňa', 'PK4'),
(401, 60, 4, NULL, 'prednášková', 'PK2'),
(501, 70, 5, NULL, 'prednášková', 'BN5');

-- Tabuľka Odbor
insert into "Odbor" (názov_odboru, popis_odboru, názov_fakulty)
values
('Informatika', 'Popis odboru informatika', 'Fakulta elektrotechniky a informatiky'),
('Strojníctvo', 'Popis odboru strojníctvo', 'Strojnícka fakulta'),
('Stavebníctvo', 'Popis odboru stavebníctvo', 'Stavebná fakulta'),
('Umenie', 'Popis odboru umenie', 'Fakulta umení'),
('Ekonomika', 'Popis odboru ekonomika', 'Ekonomická fakulta');

-- Tabuľka učitel_sídli_v
insert into "učitel_sídli_v" (id_učiteľa, číslo_miestnosti, id_budovy)
values
(1, 101, 'PK6'),
(2, 201, 'L9'),
(3, 301, 'PK4'),
(4, 401, 'PK2'),
(5, 501, 'BN5');

-- Tabuľka Študent
-- drop sequence if exists student_seq cascade;
-- create sequence student_seq;
insert into "Študent" (krstné_meno, priezvisko, študentský_email_študenta, priezvisko_za_slobodna, tel_číslo, ročník, id_rozvrhu, názov_odboru, id_stupňa_štúdia, id_adresy_študenta, id_dátumu, id_jazyka)
values
('Peter', 'Novák', 'peter.novak@student.tuke.sk', null, '+421912345678', 2, 1, 'Informatika', 1, 1, 1, 1),
('Mária', 'Kováčová', 'maria.kovacova@student.tuke.sk', 'Nováková', '+421987654321', 3, 2, 'Ekonomika', 2, 2, 2, 2),
('Tomáš', 'Horváth', 'tomas.horvath@student.tuke.sk', null, '+421955555555', 1, 3, 'Informatika', 1, 3, 3, 1),
('Jana', 'Hrušková', 'jana.hruskova@student.tuke.sk', null, '+421901234567', 2, 1, 'Stavebníctvo', 1, 4, 4, 3),
('Michal', 'Ďurica', 'michal.durica@student.tuke.sk', null, '+421945678912', 3, 2, 'Ekonomika', 2, 5, 5, 2);

-- Tabuľka Katedra
insert into "Katedra" (názov_katedry, vedúci_katedry, zameranie_katedry, názov_odboru)
values
('Katedra informatiky', 'Mgr. Ján Novák, PhD.', 'Programovanie a informačné technológie', 'Informatika'),
('Katedra ekonómie', 'Mgr. Eva Kováčová, PhD.', 'Makroekonómia a mikroekonómia', 'Ekonomika'),
('Katedra architektúry', 'RNDr. Peter Hruška, CSc.', 'Teória architektúry', 'Stavebníctvo'),
('Katedra konštrukcie', 'Doc. Mária Horvátová, PhD.', 'Teoretická konštrukcia', 'Stavebníctvo'),
('Katedra výtvarného umenia', 'Doc. Michal Ďurica, ArtD.', 'Maliarstvo a sochárstvo', 'Umenie');

-- Tabuľka učiteľ_spadá_pod
insert into "učiteľ_spadá_pod" (id_učiteľa, názov_katedry)
values
(1, 'Katedra informatiky'),
(2, 'Katedra ekonómie'),
(3, 'Katedra architektúry'),
(4, 'Katedra konštrukcie'),
(5, 'Katedra výtvarného umenia');

-- Tabuľka Predmet
insert into "Predmet" (id_predmetu, názov_predmetu, kapacita_predmetu, počet_kreditov, názov_katedry)
values
(1, 'Matematika I', 50, 6, 'Katedra architektúry'),
(2, 'Programovanie I', 40, 5, 'Katedra informatiky'),
(3, 'Ekonomika', 60, 6, 'Katedra ekonómie'),
(4, 'Architektúra I', 30, 4, 'Katedra architektúry'),
(5, 'Maliarstvo', 25, 3, 'Katedra výtvarného umenia');

-- Tabuľka Študíjna_skupina
insert into "Študíjna_skupina" (id_skupiny, kapacita_skupiny, číslo_skupiny, id_predmetu)
values
(1, 30, 1, 1),
(2, 25, 2, 1),
(3, 12, 1, 2),
(4, 10, 2, 2),
(5, 10, 1, 3);

-- Tabuľka učiteľ_vyučuje
insert into "učiteľ_vyučuje" (id_predmetu, id_učiteľa)
values
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5);

-- Tabuľka predmet_patrí_do
insert into "predmet_patrí_do" (id_rozvrhu, id_predmetu)
values
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5);

-- Tabuľka predmet_sa_vyučuje_v
insert into "predmet_sa_vyučuje_v" (deň_týždňa, od_kedy, do_kedy, id_predmetu, číslo_miestnosti, id_budovy)
values
('Pondelok', 800, 1000, 1, 101, 'PK6'),
('Utorok', 900, 1100, 2, 201, 'L9'),
('Streda', 1000, 1200, 3, 301, 'PK4'),
('Štvrtok', 1100, 1300, 4, 401, 'PK2'),
('Piatok', 1200, 1400, 5, 501, 'BN5');

-- Tabuľka študent_patrí_do_skupiny
insert into "študent_patrí_do_skupiny" (id_študenta, id_skupiny)
values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

-- Tabuľka predmet_má_typ_predmetu
insert into "predmet_má_typ_predmetu" (id_typu_predmetu, id_predmetu)
values
(1, 1),
(2, 2),
(3, 3),
(1, 4),
(2, 5);

--skript na vytvorenie 7 pohľadov, kde každý pohľad bude obsahovať aj komentár v prirodzenej jazyku vo forme úlohy (napr. 'Nájdi všetkých používateľov s krstným menom...'):
--2 pohľady s jednoduchým netriviálnym selectom nad jednou tabuľkou,
--3 pohľady so spájaním tabuliek (1x spojenie aspoň 2 tabuliek, 1x spojenie aspoň 3 tabuliek, 1x outer join),
--2 pohľady s použitím agregačných funkcií a/alebo zoskupenia.

-------------------------------------------------------------------
-- Pohľady s jednoduchým netriviálnym selectom nad jednou tabuľkou:
-- Tento pohľad vyberá údaje učiteľov, ktorých telefónne číslo končí na číslo 4.
drop view if exists "VýberUčiteľov" cascade;
create view "VýberUčiteľov" as
select id_učiteľa, krstné_meno, priezvisko, pracovný_email_učiteľa
from "Učiteľ"
where tel_číslo like '%4';

-- Tento pohľad vyberá študentov s priezviskom za slobodna.
drop view if exists "ŠtudentiSPriezviskomZaSlobodna" cascade;
create view "ŠtudentiSPriezviskomZaSlobodna" as
select id_študenta, krstné_meno, priezvisko_za_slobodna
from "Študent"
where priezvisko_za_slobodna is not null;

---------------------------------------
-- Pohľad so spojením aspoň 2 tabuliek:
-- Tento pohľad zobrazuje študentov a ich adresy.
drop view if exists "ŠtudentiNaAdresach" cascade;
create view "ŠtudentiNaAdresach" as
select s.id_študenta, s.krstné_meno, s.priezvisko, a.mesto, a.ulica, a.psč
from "Študent" s
join "Adresa_študenta" a on s.id_adresy_študenta = a.id_adresy_študenta;

----------------------------------------
-- Pohľad so spojením aspoň 3 tabuliek:
-- Tento pohľad zobrazuje študentov a do ktorých skupín sú zapísaní.
drop view if exists ŠtudentŠtudijnaSkupinaPredmet cascade;
create view ŠtudentŠtudijnaSkupinaPredmet as
select s.id_študenta, s.krstné_meno, s.priezvisko, ss.id_skupiny, ss.kapacita_skupiny, ss.číslo_skupiny
from "Študent" s
join "študent_patrí_do_skupiny" spds on s.id_študenta = spds.id_študenta
join "Študíjna_skupina" ss on spds.id_skupiny = ss.id_skupiny;



--------------------------------
-- Pohľad s použitím OUTER JOIN:
-- Tento pohľad zobrazuje učiteľov, ktorí majú titul Inžiniera.
drop view if exists "UčiteliaIng" cascade;
create view "UčiteliaIng" as
select u.id_učiteľa, u.krstné_meno, u.priezvisko
from "Učiteľ" u
right outer join "učiteľ_má_titul" t on u.id_učiteľa = t.id_učiteľa and t.názov_titulu = 'Inžinier';

------------------------------------------------------------
-- Pohľady s použitím agregačných funkcií a/alebo zoskupenia:
-- Tento pohľad vypočíta priemernú kapacitu miestností.
drop view if exists "PriemernaKapacitaMiestnosti" cascade;
create view "PriemernaKapacitaMiestnosti" as
select AVG(kapacita_miestnosti) as priemerna_kapacita
from "Miestnosť";

-- Tento pohľad zistí počet študentov podľa ročníka.
drop view if exists PočetŠtudentovPodľaRočníka cascade;
create view PočetŠtudentovPodľaRočníka as
select
    ročník,
    (select COUNT(*) from "Študent" s2 where s2.ročník = s1.ročník) as pocet_studentov
from "Študent" s1;
