-- **Level 1 — Reading**
    -- As a user, I want to see the entire catalogue.
        SELECT * 
        FROM track;
    -- As a user, I want to see the title and artist of each track.
        SELECT title,artist
        FROM track;
    -- As a user, I want to see playlists with their mood.
        SELECT mood
        FROM playlist;
    -- As a user, I want to see the genres, without duplicates.
        SELECT  DISTINCT genre
        FROM track;
-- **Level 2 — Filter**
    -- As a user, I want to see Rap tracks.
        SELECT * 
        FROM track
        WHERE genre = "Rap";
    -- As a user, I want to see the tracks of a specific artist.
        SELECT * 
        FROM track
        WHERE artist = "Eminem";
    -- As a user, I want to see tracks longer than 4 minutes.
        SELECT * 
        FROM track
        WHERE duration > 400;
    -- As a user, I want to see tracks released between 2020 and 2024.
        SELECT * 
        FROM track
        WHERE release_year > 2020 AND release_year < 2024;
        -- WHERE release_year BETWEEN 2020 AND 2024
    -- As a user, I am looking for titles that contain "night".
        SELECT *
        FROM track
        WHERE title
        LIKE "%night%";
    -- As a user, I want to see Raï, Gnaoua and Chaâbi in a single query.
        SELECT *
        FROM track
        WHERE genre IN ("Raï" ,"Gnaoua","Chaâbi");
    -- As a creator, I want to see the private playlists in the mood study.
        SELECT *
        FROM playlist
        WHERE playlist_type = 0 AND mood = "study";
-- **Level 3 — Sort and limit**
    -- As a user, I want to see the tracks from newest to oldest.
        SELECT *
        FROM track
        ORDER BY release_year DESC; 
    -- As a user, I want to see the Top 5 most listened-to tracks.
        SELECT *
        FROM track
        ORDER BY number_of_listen DESC
        LIMIT 5;
    -- As a user, I want to see the 3 shortest pieces.
        SELECT *
        FROM track
        ORDER BY duration ASC
        LIMIT 3;
    -- As a user, I want to see the tracks sorted by genre, then by title.
        SELECT *
        FROM track
        ORDER BY genre , title ASC;
    -- As a member of the team, I want to see the last 10 pieces added.
        SELECT *
        FROM track
        ORDER BY id DESC
        LIMIT 10;
-- **Level 4 — Calculate**
    -- As a member of the team, I want to know the total number of pieces
        SELECT COUNT(*) AS total_pices
        FROM track;
    -- As a member of the team, I want to know the average duration, in seconds and then in rounded minutes.
        SELECT ROUND(AVG(duration*60),2) AS averge_duration ,ROUND(AVG(duration)) AS minuts
        FROM track;
    -- As a member of the team, I want to know the duration of the longest and shortest pieces.
        SELECT MAX(duration)AS max,MIN(duration) AS min
        FROM track;
    -- As a member of the team, I want to know the total duration of the catalogue in minutes.
        SELECT SUM(duration) AS total_duration
        FROM track;
    -- As a member of the team, I want to know the total number of listens to the platform.
        SELECT SUM(number_of_listen) AS total_num_platform
        FROM track;
    -- As a creator, I want to know how many tracks are in playlist #1.
        SELECT * FROM track
        WHERE playlist_id = 2;
-- **Level 5 — Group:**
    -- As a member of the team, I want to know the number of tracks per genre.
        SELECT genre, COUNT(genre) AS total_num_genre
        FROM track
        GROUP BY genre;
    -- As a member of the team, I want to know the listenership by artist, from most to least listened to.
        SELECT artist, SUM(duration) AS num_listening_time
        FROM track
        GROUP BY artist
        ORDER BY num_listening_time DESC;
    -- As a member of the team, I want to see genres that have at least 3 tracks.
        SELECT genre,COUNT(genre) AS num_of_gener
        FROM track
        GROUP BY genre
        HAVING  num_of_gener >= 3;
    -- As a member of the team, I want to know the number of tracks in each playlist.
        SELECT playlist_id , COUNT(playlist_id) AS number_of_tracks_in_playlist
        FROM track
        GROUP BY playlist_id;
    -- As a member of the team, I want to see playlists of at least 5 tracks.
        SELECT playlist_id , COUNT(playlist_id) AS number_of_tracks_in_playlist
        FROM track
        GROUP BY playlist_id
        HAVING  number_of_tracks_in_playlist >= 5;
-- Bonus—bonus_jointures.sql
    -- As a user, I want to know the total duration of each playlist, along with its name.
        SELECT playlist.name ,track.playlist_id, SUM(track.duration) AS total_duration_playlist
        FROM track
        JOIN playlist
        ON track.playlist_id = playlist.id
        GROUP BY playlist_id;
    -- As a member of the team, I want to see empty playlists.
        SELECT playlist.id ,playlist.name,track.id
        FROM playlist
        LEFT JOIN track  
        ON track.playlist_id = playlist.id
        WHERE track.id IS NULL;
    -- As a member of the team, I want to know the number of tracks per mood.
        SELECT playlist.mood,COUNT(track.playlist_id) AS total_num_per_mood
        FROM playlist
        JOIN track 
        ON track.playlist_id = playlist.id
        GROUP BY track.playlist_id;