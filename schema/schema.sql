-- DataBase creation
CREATE DATABASE moodtape;
SHOW DATABASES;
USE moodtape;
--CREATE tabel PLAYLIST
CREATE TABLE playlist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    username VARCHAR(50) NOT NULL,
    mood ENUM("study", "gym" , "chill" , "road trip", "party"),
    playlist_type ENUM("public" , "private") DEFAULT "public",
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)
--CREATE TABLE TRACK
CREATE TABLE track (
    id INT durationAUTO_INCREMENT PRIMARY KEY,
    playlist_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    artist VARCHAR(255) NOT NULL,
    genre ENUM("Rap", "Pop", "Raï", "Gnaoua", "Chaâbi", "Electro", "Lo-fi", "R&B"),
    duration TIME,
    release_year YEAR,
    number_of_listen INT DEFAULT 0, 
    date_add TIMESTAMP  DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY  (playlist_id)  REFERENCES playlist(id) ON DELETE CASCADE
)
ALTER  TABLE playlist MODIFY playlist_type  BOOL DEFAULT TRUE
ALTER  TABLE track MODIFY genre VARCHAR(255) NOT NULL
ALTER TABLE track MODIFY number_of_listen INT CHECK (number_of_listen >0)
ALTER TABLE track MODIFY duration INT NOT NULL CHECK(duration>0)