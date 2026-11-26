CREATE DATABASE task1;
GO

USE task1;
GO

CREATE SCHEMA task;
GO

CREATE TABLE task.actor (
    act_id      INT PRIMARY KEY,
    act_fname   CHAR(20),
    act_lname   CHAR(20),
    act_gender  CHAR(1)
);

CREATE TABLE task.director (
    dir_id      INT PRIMARY KEY,
    dir_fname   CHAR(20),
    dir_lname   CHAR(20)
);

CREATE TABLE task.movie (
    mov_id           INT PRIMARY KEY,
    mov_title        CHAR(50),
    mov_year         INT,
    mov_time         INT,
    mov_lang         CHAR(50),
    mov_dt_rel       DATE,
    mov_rel_country  CHAR(5)
);

CREATE TABLE task.genres (
    gen_id     INT PRIMARY KEY,
    gen_title  CHAR(20)
);

CREATE TABLE task.reviewer (
    rev_id    INT PRIMARY KEY,
    rev_name  CHAR(30)
);

CREATE TABLE task.movie_cast (
    act_id  INT,
    mov_id  INT,
    role    CHAR(30),
    CONSTRAINT FK_cast_actor FOREIGN KEY (act_id) REFERENCES task.actor(act_id),
    CONSTRAINT FK_cast_movie FOREIGN KEY (mov_id) REFERENCES task.movie(mov_id)
);

CREATE TABLE task.movie_direction (
    dir_id  INT,
    mov_id  INT,
    CONSTRAINT FK_direction_director FOREIGN KEY (dir_id) REFERENCES task.director(dir_id),
    CONSTRAINT FK_direction_movie    FOREIGN KEY (mov_id) REFERENCES task.movie(mov_id)
);

CREATE TABLE task.movie_genres (
    mov_id  INT,
    gen_id  INT,
    CONSTRAINT FK_mg_movie  FOREIGN KEY (mov_id) REFERENCES task.movie(mov_id),
    CONSTRAINT FK_mg_genres FOREIGN KEY (gen_id) REFERENCES task.genres(gen_id)
);

CREATE TABLE task.rating (
    mov_id         INT,
    rev_id         INT,
    rev_stars      INT,
    num_o_ratings  INT,
    CONSTRAINT FK_rating_movie    FOREIGN KEY (mov_id) REFERENCES task.movie(mov_id),
    CONSTRAINT FK_rating_reviewer FOREIGN KEY (rev_id) REFERENCES task.reviewer(rev_id)
);