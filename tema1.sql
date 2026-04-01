drop database if exists social_network;
create database social_network
character set utf8mb4
collate utf8mb4_unicode_ci;

use social_network;

-- USERS

create table users(
id_user int primary key auto_increment,
prenume varchar(50) not null,
nume varchar(50) not null,
data_nasterii date null,
loc_nastere varchar(100) null,
email varchar(100) not null unique,
cv_scurt text null,
fotografie varchar(255) null
) engine=InnoDB;

-- STARI/STATUSURI
create table posts (
id_post int primary key auto_increment,
titlu varchar(120) not null,
continut text not null,
data_publicarii datetime not null default current_timestamp,
id_user int not null,

constraint fk_post_user
	foreign key (id_user) references users(id_user)
    on delete cascade
)engine=InnoDB;

create index idx_posts_user on posts (id_user);

-- FRIENDSHIPS
create table friendships (
    id_prietenie int auto_increment primary key,

    requester_id int not null,
    addressee_id int not null,

    status_prietenie enum('in_asteptare','acceptat','respins') 
        not null default 'in_asteptare',

    data_prieteniei datetime null,

    constraint fk_friendships_requester
        foreign key (requester_id) references users(id_user)
        on delete cascade,

    constraint fk_friendships_addressee
        foreign key (addressee_id) references users(id_user)
        on delete cascade,

    constraint chk_not_same_user
        check (requester_id <> addressee_id),

    constraint uq_friendship_pair
        unique (requester_id, addressee_id)
) engine=innodb;

create index idx_friendships_requester on friendships(requester_id);
create index idx_friendships_addressee on friendships(addressee_id);
create index idx_friendships_status on friendships(status_prietenie);
