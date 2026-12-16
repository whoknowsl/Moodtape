# Moodtape Database

MySQL database for **Moodtape**, a startup app where you pick a **mood** (Study, Gym, Chill, Road trip, Party) instead of searching for a song. The database runs in a **Docker container** and everything is done **in the terminal** (no graphical interface).

> Brief: Design and development of data management for a web application · 14/12/2026 to 18/12/2026

## Table of contents

1. [Project goal](#1-project-goal)
2. [Tech stack](#2-tech-stack)
3. [Project structure](#3-project-structure)
4. [ERD](#4-erd)
5. [Docker setup](#5-docker-setup)
6. [Running the scripts](#6-running-the-scripts)
7. [What each script does](#7-what-each-script-does)
8. [Bonus](#8-bonus)
9. [Screenshots](#9-screenshots)
10. [Author](#10-author)

## 1. Project goal

Moodtape needs to store playlists and the tracks they contain. In this first version, **a playlist contains many tracks, and each track belongs to only one playlist** (1:N relationship).

The project covers: modelling the data (ERD), creating the database with its rules as constraints, filling it with invented data, modifying data (CRUD), writing the queries the team needs, and a bonus with joins.

## 2. Tech stack

| Tool | Use |
| --- | --- |
| MySQL 8 | Relational database |
| Docker | Runs MySQL in the container `moodtape-db` |
| Terminal (`docker exec`) | Run every command and script |
| dbdiagram.io | Draw the ERD |
| Git / GitHub | Version control, one commit per day |

## 3. Project structure

```text
Moodtape/
├── README.md
├── captures/
│   └── dessiner-ERD.png        ERD
├── schema/
│   ├── schema.sql              database, tables and constraints
│   └── schema.png              screenshot
├── seed/
│   ├── seed.sql                sample data
│   └── seed.png                screenshot
├── crud/
│   ├── crud.sql                INSERT, UPDATE, DELETE
│   └── Screenshot_*.png        screenshots
└── queries/
    ├── queries.sql             levels 1 to 5 and bonus joins
    └── imgs/                   screenshots of the results
```

## 4. ERD

![Moodtape ERD](captures/dessiner-ERD.png)

**Relationship:** one playlist has many tracks (1:N). The foreign key `playlist_id` is in `track`, the table on the **many** side.

### Business rules turned into constraints

| Rule | Constraint |
| --- | --- |
| Identifiers are auto-generated | `PRIMARY KEY` + `AUTO_INCREMENT` |
| Name, username, title, artist, genre, duration are required | `NOT NULL` |
| Mood is one of: study, gym, chill, road trip, party | `ENUM` |
| A playlist is public by default | `DEFAULT` |
| Creation date and date added default to now | `DEFAULT CURRENT_TIMESTAMP` |
| Duration (in seconds) must be greater than 0 | `CHECK (duration > 0)` |
| Listens start at 0 and are never negative | `DEFAULT 0` + `CHECK (number_of_listen >= 0)` |
| A track is removed when its playlist is deleted | `FOREIGN KEY ... ON DELETE CASCADE` |

## 5. Docker setup

Start the MySQL 8 container with the `docker run` command provided in the brief resources:

```bash
docker run --name moodtape-db \
  -e MYSQL_ROOT_PASSWORD=<your_password> \
  -p 3306:3306 \
  -d mysql:8
```

Check that it is running, then connect:

```bash
docker ps
docker exec -it moodtape-db mysql -u root -p
```

| Command | Effect |
| --- | --- |
| `docker ps` | List running containers |
| `docker stop moodtape-db` | Stop the container |
| `docker start moodtape-db` | Start it again |
| `docker logs moodtape-db` | Read the logs |

> Never put your real password in this repository. Use a placeholder.

## 6. Running the scripts

Run the scripts **in this order**, from the project folder. Type the password when MySQL asks for it.

```bash
# 1. Create the database and tables
docker exec -i moodtape-db mysql -u root -p < schema/schema.sql

# 2. Insert the sample data
docker exec -i moodtape-db mysql -t -u root -p moodtape < seed/seed.sql

# 3. Run the CRUD examples
docker exec -i moodtape-db mysql -t -u root -p moodtape < crud/crud.sql

# 4. Run the queries (levels 1 to 5 and bonus)
docker exec -i moodtape-db mysql -t -u root -p moodtape < queries/queries.sql
```

- `-i` is required to send a file into the container.
- `-t` prints results as bordered tables.
- `<` feeds the file into MySQL.

Check the structure:

```sql
USE moodtape;
SHOW TABLES;
DESCRIBE playlist;
DESCRIBE track;
```

### Replay test on an empty database

```bash
docker exec -i moodtape-db mysql -u root -p -e "DROP DATABASE IF EXISTS moodtape;"
```

Then run scripts 1 to 4 again, in order, with no errors.

## 7. What each script does

| Script | Content |
| --- | --- |
| `schema.sql` | Creates the `moodtape` database and the tables `playlist` and `track` with their constraints |
| `seed.sql` | 5 playlists (one private, several moods) and the tracks that go in them |
| `crud.sql` | One `INSERT`, one `UPDATE` (listens + 1) and one `DELETE`. `UPDATE` and `DELETE` use `WHERE` and are preceded by a verification `SELECT` |
| `queries.sql` | Queries by level, each with a comment, plus the bonus joins at the end |

| Level | Skill | Examples |
| --- | --- | --- |
| 1: Reading | `SELECT`, `DISTINCT` | Whole catalogue, genres without duplicates |
| 2: Filter | `WHERE`, `LIKE`, `IN`, `AND` | Rap tracks, titles containing "night" |
| 3: Sort and limit | `ORDER BY`, `LIMIT` | Top 5 most listened, 3 shortest tracks |
| 4: Calculate | `COUNT`, `AVG`, `SUM`, `MIN`, `MAX`, `ROUND` | Average duration, total listens |
| 5: Group | `GROUP BY`, `HAVING` | Tracks per genre, playlists with at least 5 tracks |

Code conventions: SQL keywords in **UPPERCASE**, names in **snake_case**, and a **comment before each query**.

## 8. Bonus

### Joins

At the end of `queries/queries.sql`:

- total duration of each playlist, with its name (`JOIN` + `GROUP BY`),
- empty playlists (`LEFT JOIN` + `IS NULL`),
- number of tracks per mood.

### Second ERD: a track in several playlists

To let a track appear in **several** playlists, the relationship becomes **many-to-many (N:N)** and needs a **junction table** `playlist_track`:

```mermaid
erDiagram
    PLAYLIST ||--o{ PLAYLIST_TRACK : has
    TRACK ||--o{ PLAYLIST_TRACK : appears_in
    PLAYLIST {
        int id PK
        varchar name
        varchar username
        enum mood
        boolean playlist_type
        timestamp created_at
    }
    TRACK {
        int id PK
        varchar title
        varchar artist
        varchar genre
        int duration
        year release_year
        int number_of_listen
        timestamp date_add
    }
    PLAYLIST_TRACK {
        int playlist_id PK, FK
        int track_id PK, FK
    }
```

- `track` no longer has `playlist_id`.
- The primary key (`playlist_id`, `track_id`) prevents adding the same track twice to one playlist.
- Deleting a playlist removes its rows in `playlist_track` (`ON DELETE CASCADE`), but the tracks stay for other playlists.

## 9. Screenshots

**Schema**

![schema](schema/schema.png)

**Seed**

![seed](seed/seed.png)

**CRUD**

![crud 1](crud/Screenshot_20261215_112037.png)
![crud 2](crud/Screenshot_20261215_112522.png)
![crud 3](crud/Screenshot_20261215_113021.png)

**Queries**

![queries 1](queries/imgs/Screenshot_20261216_100402.png)
![queries 2](queries/imgs/Screenshot_20261216_100513.png)
![queries 3](queries/imgs/Screenshot_20261216_100624.png)
![queries 4](queries/imgs/Screenshot_20261216_100913.png)
![queries 5](queries/imgs/Screenshot_20261216_101017.png)
![queries 6](queries/imgs/Screenshot_20261216_101124.png)
![queries 7](queries/imgs/Screenshot_20261216_101314.png)
![queries 8](queries/imgs/Screenshot_20261216_101435.png)

## 10. Author

**Youssef Oudada**, YouCode Safi · Brief Moodtape · December 2026