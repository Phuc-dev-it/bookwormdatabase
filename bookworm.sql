create database Book_Worm_DB;
use Book_Worm_DB;


create table authors (
    id          int             not null auto_increment,
    full_name   varchar(100)    not null,
    birth_year  year,
    nationality varchar(50),
    constraint pk_authors primary key (id)
);
create table books (
    id           int             not null auto_increment,
    book_name    varchar(200)    not null,
    category     varchar(100),
    author_id    int             not null,
    price        decimal(10, 2)  not null default 0,
    publish_year year,
    constraint pk_books primary key (id),
    constraint fk_books_author
        foreign key (author_id) references authors(id)
        on update cascade
        on delete restrict,
    constraint chk_price check (price >= 0)
);
create table customers (
    id                int             not null auto_increment,
    full_name         varchar(100)    not null,
    email             varchar(150)    not null,
    phone             varchar(15)     not null,
    registration_date date            not null default (current_date),
    constraint pk_customers primary key (id),
    constraint uq_cust_email unique (email),
    constraint uq_cust_phone unique (phone)
);