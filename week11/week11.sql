select * from denormalized;
load data 
infile "C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\denormalized.csv"
into table denormalized
columns terminated by ";";

show variables like "secure_file_priv";


SELECT distinct movie_id,title,ranking,rating,year,votes,duration,oscars,budget
from denormalized;

insert into movies
SELECT distinct movie_id,title,ranking,rating,year,votes,duration,oscars,budget
from denormalized;

SELECT * FROM movies;