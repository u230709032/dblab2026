# Assumed schema (rename tables/columns to match yours):
#   director(director_id, name)
#   film(film_id, title, year, votes, oscars, budget, duration, country, genre, director_id)
#   star(star_id, name)
#   film_star(film_id, star_id)

# 1. Show the Quentin Tarantino films which have more than 500000 votes and produced before 2000.
SELECT f.*
FROM film f
JOIN director d ON f.director_id = d.director_id
WHERE d.name = 'Quentin Tarantino'
  AND f.votes > 500000
  AND f.year < 2000;

# 2. Show the films that Tom Hanks has act and have won more than 3 Oscars.
SELECT f.*
FROM film f
JOIN film_star fs ON f.film_id = fs.film_id
JOIN star s       ON fs.star_id = s.star_id
WHERE s.name = 'Tom Hanks'
  AND f.oscars > 3;

# 3. Show the history films produced in USA and whose duration is between 100-200 minutes.
SELECT *
FROM film
WHERE genre = 'History'
  AND country = 'USA'
  AND duration BETWEEN 100 AND 200;

# 4.Compute the average budget of the films directed by Peter Jackson.
SELECT AVG(f.budget) AS avg_budget
FROM film f
JOIN director d ON f.director_id = d.director_id
WHERE d.name = 'Peter Jackson';

# 5.Show the Francis Ford Coppola film that has the maximum budget.
SELECT f.*
FROM film f
JOIN director d ON f.director_id = d.director_id
WHERE d.name = 'Francis Ford Coppola'
  AND f.budget = (SELECT MAX(f2.budget)
                  FROM film f2
                  JOIN director d2 ON f2.director_id = d2.director_id
                  WHERE d2.name = 'Francis Ford Coppola');

# 6.Show the film that has the most vote and has been produced in USA.
SELECT *
FROM film
WHERE country = 'USA'
  AND votes = (SELECT MAX(votes) FROM film WHERE country = 'USA');

# 7. List all stars who have acted in more than 1 films
SELECT s.star_id, s.name, COUNT(fs.film_id) AS film_count
FROM star s
JOIN film_star fs ON s.star_id = fs.star_id
GROUP BY s.star_id, s.name
HAVING COUNT(fs.film_id) > 1;