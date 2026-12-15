-- add a track to my playlist
INSERT INTO track (playlist_id,title,artist,genre,duration,release_year,number_of_listen)
VALUES (1,"Magnetic","The Bause","House Music",301,2022,163774752);

-- when I lisent to track its lisent increase by 1
SELECT title,id,number_of_listen FROM track WHERE id = 19;

UPDATE track
SET number_of_listen = number_of_listen + 1
WHERE  id = 19;
-- remove a track from my playlist (DELETE). Both UPDATE and DELETE are preceded by a SELECT verification.
SELECT title,id,number_of_listen from track where id = 37;

DELETE from track 
WHERE id =  37;
