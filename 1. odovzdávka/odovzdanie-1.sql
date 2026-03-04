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
    email_učiteľa          varchar(40) unique not null,
    tel_číslo              int unique not null,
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

drop table if exists "Adresa_študenta" cascade;
create table "Adresa_študenta"
(
    id_adresy_študenta int primary key,
    mesto              varchar(30) not null,
    ulica              varchar(30) not null,
    krajina            varchar(30) not null,
    psč                int not null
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
    názov_fakulty varchar(30) primary key,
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
    názov_odboru  varchar(30) primary key,
    popis_odboru  varchar(400) not null,
    názov_fakulty varchar(30) not null,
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

drop table if exists "Študent" cascade;
create table "Študent"
(
    id_študenta            int primary key,
    krstné_meno            varchar(30) not null,
    priezvisko             varchar(30) not null,
    email_študenta         varchar(90) unique not null,
    priezvisko_za_slobodna varchar(30),
    tel_číslo              int unique not null,
    ročník                 int not null,
    jazyk_výučby           varchar(40) not null,
    id_rozvrhu             int not null,
    názov_odboru           varchar(30) not null,
    id_stupňa_štúdia       int not null,
    id_adresy_študenta     int not null,
    id_dátumu              int not null,
    foreign key (id_rozvrhu) references "Rozvrh" (id_rozvrhu),
    foreign key (názov_odboru) references "Odbor"(názov_odboru),
    foreign key (id_stupňa_štúdia) references "Stupeň_štúdia"(id_stupňa_štúdia),
    foreign key (id_adresy_študenta) references "Adresa_študenta"(id_adresy_študenta),
    foreign key (id_dátumu) references "Dátum_narodenia"(id_dátumu)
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
    kapacita_predmetu int not null,
    počet_kreditov    int not null,
    typ_predmetu      varchar(20) not null,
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
    deň              varchar(10) not null,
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