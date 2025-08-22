create table if not exists sponsor(
    id int AUTO_INCREMENT primary key,
    name varchar(255),
    industry varchar(255)
); 

create table if not exists event(
    id int AUTO_INCREMENT primary key,
    name varchar(255),
    date varchar(255)
); 

create table if not exists event_sponsor(
    sponsorId int,
    eventId int,
    primary key(sponsorId, eventId), 
    foreign key(sponsorId) references sponsor(id),
    foreign key(eventId) references event(id)
);